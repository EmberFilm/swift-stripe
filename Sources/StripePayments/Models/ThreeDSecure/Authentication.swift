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

extension Stripe.ThreeDSecure {
    /// The Standalone 3DS API allows you to run EMV 3D Secure (3DS) authentication using Stripe while authorizing the.
    public struct Authentication: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        public var acquirerDetails: AcquirerDetails?
        /// The amount for this 3DS Authentication.
        public var amount: Int?
        /// The URL for presenting a challenge to your cardholder, present if status is requires_challenge.
        public var challengeUrl: String?
        public var channel: Channel?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The 3DS directory server with which this 3DS Authentication was processed.
        public var directoryServer: DirectoryServer?
        /// The URL for performing issuer fingerprinting, present if fingerprinting is supported for the given payment method.
        public var fingerprintingUrl: String?
        public var flowPreference: FlowPreference?
        public var futureUsage: FutureUsage?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Indicates whether this 3DS Authentication is being performed for a payment or non-payment use case.
        public var messageCategory: MessageCategory?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// The outcome of this 3DS Authentication.
        public var outcome: Outcome?
        public var outcomeDetails: OutcomeDetails?
        /// ID of the payment method (a PaymentMethod object) to attach to this 3DS Authentication.
        @Expandable<Stripe.Ref.PaymentMethod> public var paymentMethod: String?
        /// The reason for invoking this 3DS Authentication.
        public var reason: Reason?
        public var shippingAddress: ShippingAddress?
        /// Status of this Authentication.
        public var status: Status?

        public init(
            id: ID,
            object: String,
            acquirerDetails: AcquirerDetails? = nil,
            amount: Int? = nil,
            challengeUrl: String? = nil,
            channel: Channel? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            directoryServer: DirectoryServer? = nil,
            fingerprintingUrl: String? = nil,
            flowPreference: FlowPreference? = nil,
            futureUsage: FutureUsage? = nil,
            livemode: Bool? = nil,
            messageCategory: MessageCategory? = nil,
            metadata: [String: String]? = nil,
            outcome: Outcome? = nil,
            outcomeDetails: OutcomeDetails? = nil,
            paymentMethod: String? = nil,
            reason: Reason? = nil,
            shippingAddress: ShippingAddress? = nil,
            status: Status? = nil
        ) {
            self.id = id
            self.object = object
            self.acquirerDetails = acquirerDetails
            self.amount = amount
            self.challengeUrl = challengeUrl
            self.channel = channel
            self.created = created
            self.currency = currency
            self.directoryServer = directoryServer
            self.fingerprintingUrl = fingerprintingUrl
            self.flowPreference = flowPreference
            self.futureUsage = futureUsage
            self.livemode = livemode
            self.messageCategory = messageCategory
            self.metadata = metadata
            self.outcome = outcome
            self.outcomeDetails = outcomeDetails
            self._paymentMethod = Expandable(id: paymentMethod)
            self.reason = reason
            self.shippingAddress = shippingAddress
            self.status = status
        }

        /// The 3DS directory server with which this 3DS Authentication was processed.
        public enum DirectoryServer: String, Codable, Hashable, Sendable {
            case americanExpress = "american_express"
            case cartesBancaires = "cartes_bancaires"
            case discover
            case mastercard
            case visa
        }

        /// Indicates whether this 3DS Authentication is being performed for a payment or non-payment use case.
        public enum MessageCategory: String, Codable, Hashable, Sendable {
            case nonPaymentAuthentication = "non_payment_authentication"
            case paymentAuthentication = "payment_authentication"
        }

        /// The outcome of this 3DS Authentication.
        public enum Outcome: String, Codable, Hashable, Sendable {
            case abandoned
            case attemptAcknowledged = "attempt_acknowledged"
            case authenticated
            case canceled
            case denied
            case informational
            case internalError = "internal_error"
            case notSupported = "not_supported"
            case notTriggered = "not_triggered"
            case processingError = "processing_error"
            case rejected
        }

        /// The reason for invoking this 3DS Authentication.
        public enum Reason: String, Codable, Hashable, Sendable {
            case cardholderAuthentication = "cardholder_authentication"
            case issuerRequested = "issuer_requested"
            case liabilityShift = "liability_shift"
            case processingCosts = "processing_costs"
            case regulatoryCompliance = "regulatory_compliance"
        }

        /// Status of this Authentication.
        public enum Status: String, Codable, Hashable, Sendable {
            case canceled
            case error
            case failed
            case requiresChallenge = "requires_challenge"
            case requiresSubmission = "requires_submission"
            case succeeded
        }

        /// Contains additional details about the acquirer for a 3DS Authentication.
        public struct AcquirerDetails: Codable, Hashable, Sendable {
            /// The Acquirer BIN (specific to the directory_server).
            public var acquirerBin: String?
            /// The two-letter country code of the acquirer (ISO 3166-1 alpha-2).
            public var acquirerCountry: String?
            /// The Merchant ID (or Card Acceptor ID) that your acquirer assigned you (specific to the directory_server).
            public var acquirerMerchantId: String?
            /// The merchant category code as defined by each payment system or directory server.
            public var mcc: String?
            /// The merchant name assigned by the acquirer or payment system.
            public var merchantName: String?
            /// Requestor ID if you’re enrolled in the card network’s 3DS program.
            public var requestorId: String?

            public init(
                acquirerBin: String? = nil,
                acquirerCountry: String? = nil,
                acquirerMerchantId: String? = nil,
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

        /// Contains details on the channel used (browser, 3RI) for a standalone 3DS Authentication.
        public struct Channel: Codable, Hashable, Sendable {
            public var browser: Browser?
            public var threeRI: ThreeRI?
            /// Type of channel you would prefer to use for this 3DS Authentication.
            public var `type`: Type?

            public init(
                browser: Browser? = nil,
                threeRI: ThreeRI? = nil,
                `type`: Type? = nil
            ) {
                self.browser = browser
                self.threeRI = threeRI
                self.`type` = `type`
            }

            /// Type of channel you would prefer to use for this 3DS Authentication.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case browser
                case threeRI = "three_r_i"
            }

            /// Contains details on the browser for a standalone 3DS Authentication.
            public struct Browser: Codable, Hashable, Sendable {
                /// The HTTP accept headers from the cardholder's browser.
                public var acceptHeader: String?
                /// The color depth of the cardholder’s screen.
                public var colorDepth: Int?
                /// The IP address of the browser.
                public var ipAddress: String?
                /// The cardholder browser’s ability to execute Java.
                public var javaEnabled: Bool?
                /// The cardholder browser’s ability to execute JavaScript.
                public var javascriptEnabled: Bool?
                /// An IETF BCP 47 language tag representing the browser language.
                public var language: String?
                /// The total height of the cardholder’s screen in pixels.
                public var screenHeight: Int?
                /// The total width of the cardholder’s screen in pixels.
                public var screenWidth: Int?
                /// The time difference between UTC time and the local time of the cardholder’s browser, in minutes.
                public var timezoneOffset: Int?
                /// The browser user agent.
                public var userAgent: String?

                public init(
                    acceptHeader: String? = nil,
                    colorDepth: Int? = nil,
                    ipAddress: String? = nil,
                    javaEnabled: Bool? = nil,
                    javascriptEnabled: Bool? = nil,
                    language: String? = nil,
                    screenHeight: Int? = nil,
                    screenWidth: Int? = nil,
                    timezoneOffset: Int? = nil,
                    userAgent: String? = nil
                ) {
                    self.acceptHeader = acceptHeader
                    self.colorDepth = colorDepth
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

            /// Contains details for a 3RI standalone 3DS Authentication.
            public struct ThreeRI: Codable, Hashable, Sendable {
                /// ID of the previous initial authenticated 3DS Authentication object.
                public var previousAuthentication: String?
                /// Type of the 3RI Authentication.
                public var `type`: Type?

                public init(
                    previousAuthentication: String? = nil,
                    `type`: Type? = nil
                ) {
                    self.previousAuthentication = previousAuthentication
                    self.`type` = `type`
                }

                /// Type of the 3RI Authentication.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case delayedShipment = "delayed_shipment"
                    case otherPayment = "other_payment"
                    case recurring
                    case splitShipment = "split_shipment"
                }
            }
        }

        /// Contains details of the flow preference used for a standalone 3DS Authentication.
        public struct FlowPreference: Codable, Hashable, Sendable {
            /// Type of flow you requested for this 3DS Authentication.
            public var `type`: Type?
            /// The payload `type` selects.
            public var details: Details

            fileprivate enum CodingKeys: String, CodingKey {
                case `type`
                case challenge
                case dataShare
                case frictionless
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

            /// Type of flow you requested for this 3DS Authentication.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case challenge
                case dataShare = "data_share"
                case frictionless
            }

            public struct Challenge: Codable, Hashable, Sendable {
                /// Type of challenge flow you requested for this 3DS Authentication.
                public var `type`: Type?

                public init(
                    `type`: Type? = nil
                ) {
                    self.`type` = `type`
                }

                /// Type of challenge flow you requested for this 3DS Authentication.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case mandated
                    case preferred
                }
            }

            public struct DataShare: Codable, Hashable, Sendable {
                /// Type of data share flow you requested for this 3DS Authentication.
                public var `type`: Type?

                public init(
                    `type`: Type? = nil
                ) {
                    self.`type` = `type`
                }

                /// Type of data share flow you requested for this 3DS Authentication.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case dsSpecific = "ds_specific"
                    case emvStandard = "emv_standard"
                }
            }

            public struct Frictionless: Codable, Hashable, Sendable {
                /// Type of frictionless flow you requested for this 3DS Authentication.
                public var `type`: Type?

                public init(
                    `type`: Type? = nil
                ) {
                    self.`type` = `type`
                }

                /// Type of frictionless flow you requested for this 3DS Authentication.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case lowRisk = "low_risk"
                    case none
                }
            }

            /// The payload `type` selects; `unknown` carries a type this package does not model.
            public indirect enum Details: Hashable, Sendable {
                case challenge(Challenge)
                case dataShare(DataShare)
                case frictionless(Frictionless)
                case unknown(type: String)

                public var challenge: Challenge? {
                    if case .challenge(let value) = self { return value }
                    return nil
                }
                public var dataShare: DataShare? {
                    if case .dataShare(let value) = self { return value }
                    return nil
                }
                public var frictionless: Frictionless? {
                    if case .frictionless(let value) = self { return value }
                    return nil
                }

                fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                    switch type {
                    case "challenge":
                        if let value = try container.decodeIfPresent(Challenge.self, forKey: .challenge) {
                            self = .challenge(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "data_share":
                        if let value = try container.decodeIfPresent(DataShare.self, forKey: .dataShare) {
                            self = .dataShare(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "frictionless":
                        if let value = try container.decodeIfPresent(Frictionless.self, forKey: .frictionless) {
                            self = .frictionless(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    default: self = .unknown(type: type)
                    }
                }

                fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                    switch self {
                    case .challenge(let value): try container.encode(value, forKey: .challenge)
                    case .dataShare(let value): try container.encode(value, forKey: .dataShare)
                    case .frictionless(let value): try container.encode(value, forKey: .frictionless)
                    default: break
                    }
                }
            }
        }

        /// Contains information about the future authorisations related to this authentication.
        public struct FutureUsage: Codable, Hashable, Sendable {
            public var installment: Installment?
            public var recurring: Recurring?
            /// The type of future usage declared for this 3DS Authentication.
            public var `type`: Type?

            public init(
                installment: Installment? = nil,
                recurring: Recurring? = nil,
                `type`: Type? = nil
            ) {
                self.installment = installment
                self.recurring = recurring
                self.`type` = `type`
            }

            /// The type of future usage declared for this 3DS Authentication.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case cardOnFile = "card_on_file"
                case installment
                case recurring
            }

            /// Details about installment payments.
            public struct Installment: Codable, Hashable, Sendable {
                /// A non-negative integer representing the amount in the smallest currency unit.
                public var amount: Int?
                public var expiry: Expiry?
                /// The unit of time for `interval_count`.
                public var interval: String?
                /// The minimum number of time intervals between authorizations.
                public var intervalCount: Int?
                /// The maximum number of installments.
                public var number: Int?

                public init(
                    amount: Int? = nil,
                    expiry: Expiry? = nil,
                    interval: String? = nil,
                    intervalCount: Int? = nil,
                    number: Int? = nil
                ) {
                    self.amount = amount
                    self.expiry = expiry
                    self.interval = interval
                    self.intervalCount = intervalCount
                    self.number = number
                }

                /// Information about recurring payment expiry.
                public struct Expiry: Codable, Hashable, Sendable {
                    public var date: String?
                    public var `type`: Type?

                    public init(
                        date: String? = nil,
                        `type`: Type? = nil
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

            /// Details about recurring payments.
            public struct Recurring: Codable, Hashable, Sendable {
                /// A non-negative integer representing the amount in the smallest currency unit.
                public var amount: Int?
                public var expiry: Expiry?
                /// The unit of time for `interval_count`.
                public var interval: String?
                /// The minimum number of time intervals between authorizations.
                public var intervalCount: Int?

                public init(
                    amount: Int? = nil,
                    expiry: Expiry? = nil,
                    interval: String? = nil,
                    intervalCount: Int? = nil
                ) {
                    self.amount = amount
                    self.expiry = expiry
                    self.interval = interval
                    self.intervalCount = intervalCount
                }

                /// Information about recurring payment expiry.
                public struct Expiry: Codable, Hashable, Sendable {
                    public var date: String?
                    public var `type`: Type?

                    public init(
                        date: String? = nil,
                        `type`: Type? = nil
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

        /// Contains details on the result for a standalone 3DS Authentication.
        public struct OutcomeDetails: Codable, Hashable, Sendable {
            /// Universally unique transaction identifier assigned by the issuer to identify the transaction.
            public var acsTransactionId: String?
            /// The Authentication Response Message (ARes) is the issuer's response to the AReq message.
            public var ares: String?
            /// TransStatus field on the ARes.
            public var aresTransStatus: AresTransStatus?
            /// A 28-character Base64 string proving that 3DS was completed.
            public var cryptogram: String?
            /// The 3DS2 Directory Server Transaction ID.
            public var dsTransactionId: String?
            /// Electronic Commerce Indicator provided by the issuer to indicate the result of this 3DS Authentication.
            public var eci: String?
            public var networkDetails: NetworkDetails?
            /// The 3DS protocol version used for this 3DS Authentication.
            public var protocolVersion: ProtocolVersion?
            /// The indicator provided to the issuer by Stripe in the AReq that indicates whether a challenge is requested for this.
            public var requestorChallengeIndicator: RequestorChallengeIndicator?
            /// The Results Request Message (RReq) communicates the results of the authentication or verification.
            public var rreq: String?
            /// TransStatus field on the RReq.
            public var rreqTransStatus: RreqTransStatus?
            /// Universally unique transaction identifier assigned by Stripe to identify the transaction.
            public var threeDsServerTransactionId: String?

            public init(
                acsTransactionId: String? = nil,
                ares: String? = nil,
                aresTransStatus: AresTransStatus? = nil,
                cryptogram: String? = nil,
                dsTransactionId: String? = nil,
                eci: String? = nil,
                networkDetails: NetworkDetails? = nil,
                protocolVersion: ProtocolVersion? = nil,
                requestorChallengeIndicator: RequestorChallengeIndicator? = nil,
                rreq: String? = nil,
                rreqTransStatus: RreqTransStatus? = nil,
                threeDsServerTransactionId: String? = nil
            ) {
                self.acsTransactionId = acsTransactionId
                self.ares = ares
                self.aresTransStatus = aresTransStatus
                self.cryptogram = cryptogram
                self.dsTransactionId = dsTransactionId
                self.eci = eci
                self.networkDetails = networkDetails
                self.protocolVersion = protocolVersion
                self.requestorChallengeIndicator = requestorChallengeIndicator
                self.rreq = rreq
                self.rreqTransStatus = rreqTransStatus
                self.threeDsServerTransactionId = threeDsServerTransactionId
            }

            /// TransStatus field on the ARes.
            public enum AresTransStatus: String, Codable, Hashable, Sendable {
                case A
                case C
                case D
                case I
                case N
                case R
                case S
                case U
                case Y
            }

            /// The 3DS protocol version used for this 3DS Authentication.
            public enum ProtocolVersion: String, Codable, Hashable, Sendable {
                case value2_1_0 = "2.1.0"
                case value2_2_0 = "2.2.0"
                case value2_3_1 = "2.3.1"
            }

            /// The indicator provided to the issuer by Stripe in the AReq that indicates whether a challenge is requested for this.
            public enum RequestorChallengeIndicator: String, Codable, Hashable, Sendable {
                case value01 = "01"
                case value02 = "02"
                case value03 = "03"
                case value04 = "04"
                case value05 = "05"
                case value06 = "06"
            }

            /// TransStatus field on the RReq.
            public enum RreqTransStatus: String, Codable, Hashable, Sendable {
                case A
                case C
                case D
                case I
                case N
                case R
                case S
                case U
                case Y
            }

            /// Contains details specific to the individual network.
            public struct NetworkDetails: Codable, Hashable, Sendable {
                public var cartesBancaires: CartesBancaires?

                public init(
                    cartesBancaires: CartesBancaires? = nil
                ) {
                    self.cartesBancaires = cartesBancaires
                }

                /// Contains details for Cartes Bancaires specific fields in the authentication outcomes.
                public struct CartesBancaires: Codable, Hashable, Sendable {
                    /// The cryptogram calculation algorithm used by the card Issuer's ACS to calculate the Authentication cryptogram.
                    public var avalgo: String?
                    /// The exemption indicator returned from Cartes Bancaires in the ARes.
                    public var cbExemption: String?
                    /// The risk score returned from Cartes Bancaires in the ARes.
                    public var cbScore: String?

                    public init(
                        avalgo: String? = nil,
                        cbExemption: String? = nil,
                        cbScore: String? = nil
                    ) {
                        self.avalgo = avalgo
                        self.cbExemption = cbExemption
                        self.cbScore = cbScore
                    }
                }
            }
        }

        /// Contains details about the shipping address for a 3DS Authentication.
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

extension Stripe.Ref.ThreeDSecureAuthentication: Stripe.ResourceReference {
    public typealias Model = Stripe.ThreeDSecure.Authentication
}
