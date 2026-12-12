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

extension Stripe.ThreeDSecure.Authentication {
    public enum Cancel {}
    public enum Create {}
    public enum List {}
    public enum Retrieve {}
    public enum Submit {}
}

// POST /v1/three_d_secure/authentications/{authentication}/cancel
extension Stripe.ThreeDSecure.Authentication.Cancel {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?

        public init(
            expand: [String]? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil
        ) {
            self.expand = expand
            self.metadata = metadata
        }
    }

    public typealias Response = Stripe.ThreeDSecure.Authentication
}

// POST /v1/three_d_secure/authentications
extension Stripe.ThreeDSecure.Authentication.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Contains additional details about the acquirer for this 3DS Authentication.
        public var acquirerDetails: AcquirerDetails?
        /// A non-negative integer representing the amount in the smallest currency unit.
        public var amount: Int?
        /// Contains additional details on the channel used for this 3DS Authentication.
        public var channel: Channel
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The 3DS directory server with which this 3DS Authentication was processed.
        public var directoryServer: DirectoryServer?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Contains additional details on your flow preference for this 3DS Authentication.
        public var flowPreference: FlowPreference?
        /// Contains information about future usage of this 3DS Authentication.
        public var futureUsage: FutureUsage?
        /// Indicates whether this 3DS Authentication is being performed for a payment or non-payment use case.
        public var messageCategory: MessageCategory
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// ID of the payment method (a PaymentMethod object) to attach to this 3DS Authentication.
        public var paymentMethod: String?
        /// Hash used to generate the PaymentMethod to be used for this Authentication.
        public var paymentMethodData: PaymentMethodData?
        /// The reason for invoking standalone 3DS.
        public var reason: Reason?
        /// The shipping address requested by the cardholder.
        public var shippingAddress: ShippingAddress?
        /// Set to `always` to skip the fingerprinting step and submit this Authentication immediately or.
        public var submit: Submit?

        public init(
            acquirerDetails: AcquirerDetails? = nil,
            amount: Int? = nil,
            channel: Channel,
            currency: Stripe.Currency? = nil,
            directoryServer: DirectoryServer? = nil,
            expand: [String]? = nil,
            flowPreference: FlowPreference? = nil,
            futureUsage: FutureUsage? = nil,
            messageCategory: MessageCategory,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            paymentMethod: String? = nil,
            paymentMethodData: PaymentMethodData? = nil,
            reason: Reason? = nil,
            shippingAddress: ShippingAddress? = nil,
            submit: Submit? = nil
        ) {
            self.acquirerDetails = acquirerDetails
            self.amount = amount
            self.channel = channel
            self.currency = currency
            self.directoryServer = directoryServer
            self.expand = expand
            self.flowPreference = flowPreference
            self.futureUsage = futureUsage
            self.messageCategory = messageCategory
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.paymentMethodData = paymentMethodData
            self.reason = reason
            self.shippingAddress = shippingAddress
            self.submit = submit
        }

        public enum DirectoryServer: String, Codable, Hashable, Sendable {
            case americanExpress = "american_express"
            case cartesBancaires = "cartes_bancaires"
            case discover
            case mastercard
            case visa
        }

        public enum MessageCategory: String, Codable, Hashable, Sendable {
            case nonPaymentAuthentication = "non_payment_authentication"
            case paymentAuthentication = "payment_authentication"
        }

        public enum Reason: String, Codable, Hashable, Sendable {
            case cardholderAuthentication = "cardholder_authentication"
            case issuerRequested = "issuer_requested"
            case liabilityShift = "liability_shift"
            case processingCosts = "processing_costs"
            case regulatoryCompliance = "regulatory_compliance"
        }

        public enum Submit: String, Codable, Hashable, Sendable {
            case always
            case ifFingerprintingNotSupported = "if_fingerprinting_not_supported"
            case never
        }

        /// Contains additional details about the acquirer for this 3DS Authentication.
        public struct AcquirerDetails: Codable, Hashable, Sendable {
            /// The Acquirer BIN (specific to the directory_server).
            public var acquirerBin: String
            /// The two-letter country code of the acquirer (ISO 3166-1 alpha-2).
            public var acquirerCountry: String
            /// The Merchant ID (or Card Acceptor ID) that your acquirer assigned you (specific to the directory_server).
            public var acquirerMerchantId: String
            /// The merchant category code as defined by each payment system or directory server.
            public var mcc: String?
            /// The merchant name assigned by the acquirer or payment system.
            public var merchantName: String?
            /// Requestor ID if you’re enrolled in the card network’s 3DS program.
            public var requestorId: String?

            public init(
                acquirerBin: String,
                acquirerCountry: String,
                acquirerMerchantId: String,
                mcc: String? = nil,
                merchantName: String? = nil,
                requestorId: String? = nil
            ) {
                self.acquirerBin = acquirerBin
                self.acquirerCountry = acquirerCountry
                self.acquirerMerchantId = acquirerMerchantId
                self.mcc = mcc
                self.merchantName = merchantName
                self.requestorId = requestorId
            }
        }

        /// Contains additional details on the channel used for this 3DS Authentication.
        public struct Channel: Codable, Hashable, Sendable {
            /// Contains additional details about the browser details you collected.
            public var browser: Browser?
            /// Contains additional details about the 3DS Requestor Initiated (3RI) channel.
            public var threeRI: ThreeRI?
            /// Type of channel you would prefer to use for this 3DS Authentication.
            public var `type`: Type

            public init(
                browser: Browser? = nil,
                threeRI: ThreeRI? = nil,
                `type`: Type
            ) {
                self.browser = browser
                self.threeRI = threeRI
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case browser
                case threeRI = "three_r_i"
            }

            /// Contains additional details about the browser details you collected.
            public struct Browser: Codable, Hashable, Sendable {
                /// The HTTP accept headers from the cardholder's browser.
                public var acceptHeader: String
                /// The color depth of the cardholder’s screen.
                public var colorDepth: Int?
                /// Unique and immutable identifier linked to a device that is consistent across 3DS transactions for the specific user.
                public var deviceId: String?
                /// The IP address of the browser.
                public var ipAddress: String
                /// The cardholder browser’s ability to execute Java.
                public var javaEnabled: Bool?
                /// The cardholder browser’s ability to execute JavaScript.
                public var javascriptEnabled: Bool
                /// An IETF BCP 47 language tag representing the browser language.
                public var language: String
                /// The total height of the cardholder’s screen in pixels.
                public var screenHeight: Int?
                /// The total width of the cardholder’s screen in pixels.
                public var screenWidth: Int?
                /// The time difference between UTC time and the local time of the cardholder’s browser, in minutes.
                public var timezoneOffset: Int?
                /// The browser user agent.
                public var userAgent: String

                public init(
                    acceptHeader: String,
                    colorDepth: Int? = nil,
                    deviceId: String? = nil,
                    ipAddress: String,
                    javaEnabled: Bool? = nil,
                    javascriptEnabled: Bool,
                    language: String,
                    screenHeight: Int? = nil,
                    screenWidth: Int? = nil,
                    timezoneOffset: Int? = nil,
                    userAgent: String
                ) {
                    self.acceptHeader = acceptHeader
                    self.colorDepth = colorDepth
                    self.deviceId = deviceId
                    self.ipAddress = ipAddress
                    self.javaEnabled = javaEnabled
                    self.javascriptEnabled = javascriptEnabled
                    self.language = language
                    self.screenHeight = screenHeight
                    self.screenWidth = screenWidth
                    self.timezoneOffset = timezoneOffset
                    self.userAgent = userAgent
                }
            }

            /// Contains additional details about the 3DS Requestor Initiated (3RI) channel.
            public struct ThreeRI: Codable, Hashable, Sendable {
                /// ID of a prior `Authentication`.
                public var previousAuthentication: String
                /// It provides additional information to the ACS to determine the best approach for handling a 3RI request.
                public var `type`: Type

                public init(
                    previousAuthentication: String,
                    `type`: Type
                ) {
                    self.previousAuthentication = previousAuthentication
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case delayedShipment = "delayed_shipment"
                    case otherPayment = "other_payment"
                    case recurring
                    case splitShipment = "split_shipment"
                }
            }
        }

        /// Contains additional details on your flow preference for this 3DS Authentication.
        public struct FlowPreference: Codable, Hashable, Sendable {
            /// Contains additional details about your challenge flow preference for this 3DS Authentication.
            public var challenge: Challenge?
            /// Contains additional details about your data share only flow preference for this 3DS Authentication.
            public var dataShare: DataShare?
            /// Contains additional details about your frictionless flow preference for this 3DS Authentication.
            public var frictionless: Frictionless?
            /// Type of flow you requested for this 3DS Authentication.
            public var `type`: Type

            public init(
                challenge: Challenge? = nil,
                dataShare: DataShare? = nil,
                frictionless: Frictionless? = nil,
                `type`: Type
            ) {
                self.challenge = challenge
                self.dataShare = dataShare
                self.frictionless = frictionless
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case challenge
                case dataShare = "data_share"
                case frictionless
            }

            /// Contains additional details about your challenge flow preference for this 3DS Authentication.
            public struct Challenge: Codable, Hashable, Sendable {
                /// Type of challenge flow you requested for this 3DS Authentication.
                public var `type`: Type

                public init(
                    `type`: Type
                ) {
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case mandated
                    case preferred
                }
            }

            /// Contains additional details about your data share only flow preference for this 3DS Authentication.
            public struct DataShare: Codable, Hashable, Sendable {
                /// Type of data share only flow you requested for this 3DS Authentication.
                public var `type`: Type

                public init(
                    `type`: Type
                ) {
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case dsSpecific = "ds_specific"
                    case emvStandard = "emv_standard"
                }
            }

            /// Contains additional details about your frictionless flow preference for this 3DS Authentication.
            public struct Frictionless: Codable, Hashable, Sendable {
                /// Type of frictionless flow you requested for this 3DS Authentication.
                public var `type`: Type

                public init(
                    `type`: Type
                ) {
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case lowRisk = "low_risk"
                    case none
                }
            }
        }

        /// Contains information about future usage of this 3DS Authentication.
        public struct FutureUsage: Codable, Hashable, Sendable {
            /// Parameters related to an installment payment.
            public var installment: Installment?
            /// Parameters related to a recurring payment.
            public var recurring: Recurring?
            /// The type of future usage declared for this 3DS Authentication.
            public var `type`: Type

            public init(
                installment: Installment? = nil,
                recurring: Recurring? = nil,
                `type`: Type
            ) {
                self.installment = installment
                self.recurring = recurring
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case cardOnFile = "card_on_file"
                case installment
                case recurring
            }

            /// Parameters related to an installment payment.
            public struct Installment: Codable, Hashable, Sendable {
                /// A non-negative integer representing the future authorizations' amount in the smallest currency unit.
                public var amount: Int
                /// Information about the expiry of the future usage of this authentication.
                public var expiry: Expiry
                /// The unit of time for `interval_count`.
                public var interval: String?
                /// The minimum number of time intervals between authorizations.
                public var intervalCount: Int?
                /// The maximum number of installments.
                public var number: Int

                public init(
                    amount: Int,
                    expiry: Expiry,
                    interval: String? = nil,
                    intervalCount: Int? = nil,
                    number: Int
                ) {
                    self.amount = amount
                    self.expiry = expiry
                    self.interval = interval
                    self.intervalCount = intervalCount
                    self.number = number
                }

                /// Information about the expiry of the future usage of this authentication.
                public struct Expiry: Codable, Hashable, Sendable {
                    /// The date before which the last authorization related to this authentication will occur.
                    public var date: String?
                    /// The type of expiry for the future use of this authentication.
                    public var `type`: Type

                    public init(
                        date: String? = nil,
                        `type`: Type
                    ) {
                        self.date = date
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case date
                        case never
                    }
                }
            }

            /// Parameters related to a recurring payment.
            public struct Recurring: Codable, Hashable, Sendable {
                /// A non-negative integer representing the future authorizations' amount in the smallest currency unit.
                public var amount: Int
                /// Information about the expiry of the future usage of this authentication.
                public var expiry: Expiry
                /// The unit of time for `interval_count`.
                public var interval: String?
                /// The minimum number of time intervals between authorizations.
                public var intervalCount: Int?

                public init(
                    amount: Int,
                    expiry: Expiry,
                    interval: String? = nil,
                    intervalCount: Int? = nil
                ) {
                    self.amount = amount
                    self.expiry = expiry
                    self.interval = interval
                    self.intervalCount = intervalCount
                }

                /// Information about the expiry of the future usage of this authentication.
                public struct Expiry: Codable, Hashable, Sendable {
                    /// The date before which the last authorization related to this authentication will occur.
                    public var date: String?
                    /// The type of expiry for the future use of this authentication.
                    public var `type`: Type

                    public init(
                        date: String? = nil,
                        `type`: Type
                    ) {
                        self.date = date
                        self.`type` = `type`
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case date
                        case never
                    }
                }
            }
        }

        /// Hash used to generate the PaymentMethod to be used for this Authentication.
        public struct PaymentMethodData: Codable, Hashable, Sendable {
            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public var billingDetails: BillingDetails?
            public var card: Card
            /// The type of the PaymentMethod.
            public var `type`: String

            public init(
                billingDetails: BillingDetails? = nil,
                card: Card,
                `type`: String
            ) {
                self.billingDetails = billingDetails
                self.card = card
                self.`type` = `type`
            }

            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public struct BillingDetails: Codable, Hashable, Sendable {
                /// Billing address.
                public var address: Address?
                /// Email address.
                public var email: String?
                /// Full name.
                public var name: String?
                /// Billing phone number (including extension).
                public var phone: String?

                public init(
                    address: Address? = nil,
                    email: String? = nil,
                    name: String? = nil,
                    phone: String? = nil
                ) {
                    self.address = address
                    self.email = email
                    self.name = name
                    self.phone = phone
                }

                /// Billing address.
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
                    /// Country subdivision code defined in ISO 3166-2.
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

            public struct Card: Codable, Hashable, Sendable {
                public var cvc: String?
                public var expMonth: Int
                public var expYear: Int
                public var number: String

                public init(
                    cvc: String? = nil,
                    expMonth: Int,
                    expYear: Int,
                    number: String
                ) {
                    self.cvc = cvc
                    self.expMonth = expMonth
                    self.expYear = expYear
                    self.number = number
                }
            }
        }

        /// The shipping address requested by the cardholder.
        public struct ShippingAddress: Codable, Hashable, Sendable {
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
            /// Country subdivision code defined in ISO 3166-2.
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

    public typealias Response = Stripe.ThreeDSecure.Authentication
}

// GET /v1/three_d_secure/authentications
extension Stripe.ThreeDSecure.Authentication.List {
    public struct Request: Codable, Hashable, Sendable {
        /// A filter on the list, based on the object `created` field.
        public var created: Stripe.RangeQuery?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// Only return 3D Secure Authentications for specified status.
        public var status: Status?

        public init(
            created: Stripe.RangeQuery? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil,
            status: Status? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }

        public enum Status: String, Codable, Hashable, Sendable {
            case canceled
            case error
            case failed
            case requiresChallenge = "requires_challenge"
            case requiresSubmission = "requires_submission"
            case succeeded
        }
    }

    public typealias Response = Stripe.Page<Stripe.ThreeDSecure.Authentication>
}

// GET /v1/three_d_secure/authentications/{authentication}
extension Stripe.ThreeDSecure.Authentication.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.ThreeDSecure.Authentication
}

// POST /v1/three_d_secure/authentications/{authentication}/submit
extension Stripe.ThreeDSecure.Authentication.Submit {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The fingerprinting result of the issuer fingerprinting step.
        public var fingerprintingResult: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?

        public init(
            expand: [String]? = nil,
            fingerprintingResult: String? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil
        ) {
            self.expand = expand
            self.fingerprintingResult = fingerprintingResult
            self.metadata = metadata
        }
    }

    public typealias Response = Stripe.ThreeDSecure.Authentication
}
