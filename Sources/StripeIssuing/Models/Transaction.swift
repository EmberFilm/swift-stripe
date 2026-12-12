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

/// Any use of an issued card that results in funds entering or leaving your Stripe account, such as a completed purchase.
public struct Transaction: Codable, Hashable, Sendable, Identifiable {
    public typealias ID = String
    public let id: ID
    /// String representing the object's type.
    public let object: String
    /// The transaction amount, which will be reflected in your balance.
    public var amount: Int?
    /// Detailed breakdown of amount components.
    public var amountDetails: AmountDetails?
    /// The `Authorization` object that led to this transaction.
    @Expandable<Stripe.Ref.IssuingAuthorization> public var authorization: String?
    /// ID of the balance transaction associated with this transaction.
    @Expandable<Stripe.Ref.BalanceTransaction> public var balanceTransaction: String?
    /// The card used to make this transaction.
    @Expandable<Stripe.Ref.IssuingCard> public var card: String?
    /// The cardholder to whom this transaction belongs.
    @Expandable<Stripe.Ref.IssuingCardholder> public var cardholder: String?
    /// Time at which the object was created.
    public var created: Date?
    /// Three-letter ISO currency code, in lowercase.
    public var currency: Stripe.Currency?
    /// If you've disputed the transaction, the ID of the dispute.
    @Expandable<Stripe.Ref.IssuingDispute> public var dispute: String?
    /// If the object exists in live mode, the value is `true`.
    public var livemode: Bool?
    /// The amount that the merchant will receive, denominated in `merchant_currency` and in the smallest currency unit.
    public var merchantAmount: Int?
    /// The currency with which the merchant is taking payment.
    public var merchantCurrency: Stripe.Currency?
    public var merchantData: Stripe.Shared.MerchantData?
    /// Set of key-value pairs that you can attach to an object.
    public var metadata: [String: String]?
    /// Details about the transaction, such as processing dates, set by the card network.
    public var networkData: NetworkData?
    /// Additional purchase information that is optionally provided by the merchant.
    public var purchaseDetails: PurchaseDetails?
    /// Token object used for this transaction.
    @Expandable<Stripe.Ref.IssuingToken> public var token: String?
    /// Treasury details related to this transaction if it was created on a.
    public var treasury: Treasury?
    /// The nature of the transaction.
    public var `type`: Type?
    /// The digital wallet used for this transaction.
    public var wallet: Wallet?

    public init(
        id: ID,
        object: String,
        amount: Int? = nil,
        amountDetails: AmountDetails? = nil,
        authorization: String? = nil,
        balanceTransaction: String? = nil,
        card: String? = nil,
        cardholder: String? = nil,
        created: Date? = nil,
        currency: Stripe.Currency? = nil,
        dispute: String? = nil,
        livemode: Bool? = nil,
        merchantAmount: Int? = nil,
        merchantCurrency: Stripe.Currency? = nil,
        merchantData: Stripe.Shared.MerchantData? = nil,
        metadata: [String: String]? = nil,
        networkData: NetworkData? = nil,
        purchaseDetails: PurchaseDetails? = nil,
        token: String? = nil,
        treasury: Treasury? = nil,
        `type`: Type? = nil,
        wallet: Wallet? = nil
    ) {
        self.id = id
        self.object = object
        self.amount = amount
        self.amountDetails = amountDetails
        self._authorization = Expandable(id: authorization)
        self._balanceTransaction = Expandable(id: balanceTransaction)
        self._card = Expandable(id: card)
        self._cardholder = Expandable(id: cardholder)
        self.created = created
        self.currency = currency
        self._dispute = Expandable(id: dispute)
        self.livemode = livemode
        self.merchantAmount = merchantAmount
        self.merchantCurrency = merchantCurrency
        self.merchantData = merchantData
        self.metadata = metadata
        self.networkData = networkData
        self.purchaseDetails = purchaseDetails
        self._token = Expandable(id: token)
        self.treasury = treasury
        self.`type` = `type`
        self.wallet = wallet
    }

    /// The nature of the transaction.
    public enum `Type`: String, Codable, Hashable, Sendable {
        case capture
        case refund
    }

    /// The digital wallet used for this transaction.
    public enum Wallet: String, Codable, Hashable, Sendable {
        case applePay = "apple_pay"
        case googlePay = "google_pay"
        case samsungPay = "samsung_pay"
    }

    public struct AmountDetails: Codable, Hashable, Sendable {
        /// The fee charged by the ATM for the cash withdrawal.
        public var atmFee: Int?
        /// The amount of cash requested by the cardholder.
        public var cashbackAmount: Int?

        public init(
            atmFee: Int? = nil,
            cashbackAmount: Int? = nil
        ) {
            self.atmFee = atmFee
            self.cashbackAmount = cashbackAmount
        }
    }

    public struct NetworkData: Codable, Hashable, Sendable {
        /// A code created by Stripe which is shared with the merchant to validate the authorization.
        public var authorizationCode: String?
        /// The date the transaction was processed by the card network.
        public var processingDate: String?
        /// Unique identifier for the authorization assigned by the card network used to match subsequent messages, disputes, and.
        public var transactionId: String?

        public init(
            authorizationCode: String? = nil,
            processingDate: String? = nil,
            transactionId: String? = nil
        ) {
            self.authorizationCode = authorizationCode
            self.processingDate = processingDate
            self.transactionId = transactionId
        }
    }

    public struct PurchaseDetails: Codable, Hashable, Sendable {
        /// Fleet-specific information for transactions using Fleet cards.
        public var fleet: Fleet?
        /// Information about the flight that was purchased with this transaction.
        public var flight: Flight?
        /// Information about fuel that was purchased with this transaction.
        public var fuel: Fuel?
        /// Information about lodging that was purchased with this transaction.
        public var lodging: Lodging?
        /// The line items in the purchase.
        public var receipt: [Receipt]?
        /// A merchant-specific order number.
        public var reference: String?

        public init(
            fleet: Fleet? = nil,
            flight: Flight? = nil,
            fuel: Fuel? = nil,
            lodging: Lodging? = nil,
            receipt: [Receipt]? = nil,
            reference: String? = nil
        ) {
            self.fleet = fleet
            self.flight = flight
            self.fuel = fuel
            self.lodging = lodging
            self.receipt = receipt
            self.reference = reference
        }

        public struct Fleet: Codable, Hashable, Sendable {
            /// Answers to prompts presented to cardholder at point of sale.
            public var cardholderPromptData: CardholderPromptData?
            /// The type of purchase.
            public var purchaseType: String?
            /// More information about the total amount.
            public var reportedBreakdown: ReportedBreakdown?
            /// The type of fuel service.
            public var serviceType: String?

            public init(
                cardholderPromptData: CardholderPromptData? = nil,
                purchaseType: String? = nil,
                reportedBreakdown: ReportedBreakdown? = nil,
                serviceType: String? = nil
            ) {
                self.cardholderPromptData = cardholderPromptData
                self.purchaseType = purchaseType
                self.reportedBreakdown = reportedBreakdown
                self.serviceType = serviceType
            }

            public struct CardholderPromptData: Codable, Hashable, Sendable {
                /// Driver ID.
                public var driverId: String?
                /// Odometer reading.
                public var odometer: Int?
                /// An alphanumeric ID.
                public var unspecifiedId: String?
                /// User ID.
                public var userId: String?
                /// Vehicle number.
                public var vehicleNumber: String?

                public init(
                    driverId: String? = nil,
                    odometer: Int? = nil,
                    unspecifiedId: String? = nil,
                    userId: String? = nil,
                    vehicleNumber: String? = nil
                ) {
                    self.driverId = driverId
                    self.odometer = odometer
                    self.unspecifiedId = unspecifiedId
                    self.userId = userId
                    self.vehicleNumber = vehicleNumber
                }
            }

            public struct ReportedBreakdown: Codable, Hashable, Sendable {
                /// Breakdown of fuel portion of the purchase.
                public var fuel: Fuel?
                /// Breakdown of non-fuel portion of the purchase.
                public var nonFuel: NonFuel?
                /// Information about tax included in this transaction.
                public var tax: Tax?

                public init(
                    fuel: Fuel? = nil,
                    nonFuel: NonFuel? = nil,
                    tax: Tax? = nil
                ) {
                    self.fuel = fuel
                    self.nonFuel = nonFuel
                    self.tax = tax
                }

                public struct Fuel: Codable, Hashable, Sendable {
                    /// Gross fuel amount that should equal Fuel Volume multiplied by Fuel Unit Cost, inclusive of taxes.
                    public var grossAmountDecimal: String?

                    public init(
                        grossAmountDecimal: String? = nil
                    ) {
                        self.grossAmountDecimal = grossAmountDecimal
                    }
                }

                public struct NonFuel: Codable, Hashable, Sendable {
                    /// Gross non-fuel amount that should equal the sum of the line items, inclusive of taxes.
                    public var grossAmountDecimal: String?

                    public init(
                        grossAmountDecimal: String? = nil
                    ) {
                        self.grossAmountDecimal = grossAmountDecimal
                    }
                }

                public struct Tax: Codable, Hashable, Sendable {
                    /// Amount of state or provincial Sales Tax included in the transaction amount.
                    public var localAmountDecimal: String?
                    /// Amount of national Sales Tax or VAT included in the transaction amount.
                    public var nationalAmountDecimal: String?

                    public init(
                        localAmountDecimal: String? = nil,
                        nationalAmountDecimal: String? = nil
                    ) {
                        self.localAmountDecimal = localAmountDecimal
                        self.nationalAmountDecimal = nationalAmountDecimal
                    }
                }
            }
        }

        public struct Flight: Codable, Hashable, Sendable {
            /// The time that the flight departed.
            public var departureAt: Int?
            /// The name of the passenger.
            public var passengerName: String?
            /// Whether the ticket is refundable.
            public var refundable: Bool?
            /// The legs of the trip.
            public var segments: [Segments]?
            /// The travel agency that issued the ticket.
            public var travelAgency: String?

            public init(
                departureAt: Int? = nil,
                passengerName: String? = nil,
                refundable: Bool? = nil,
                segments: [Segments]? = nil,
                travelAgency: String? = nil
            ) {
                self.departureAt = departureAt
                self.passengerName = passengerName
                self.refundable = refundable
                self.segments = segments
                self.travelAgency = travelAgency
            }

            public struct Segments: Codable, Hashable, Sendable {
                /// The three-letter IATA airport code of the flight's destination.
                public var arrivalAirportCode: String?
                /// The airline carrier code.
                public var carrier: String?
                /// The three-letter IATA airport code that the flight departed from.
                public var departureAirportCode: String?
                /// The flight number.
                public var flightNumber: String?
                /// The flight's service class.
                public var serviceClass: String?
                /// Whether a stopover is allowed on this flight.
                public var stopoverAllowed: Bool?

                public init(
                    arrivalAirportCode: String? = nil,
                    carrier: String? = nil,
                    departureAirportCode: String? = nil,
                    flightNumber: String? = nil,
                    serviceClass: String? = nil,
                    stopoverAllowed: Bool? = nil
                ) {
                    self.arrivalAirportCode = arrivalAirportCode
                    self.carrier = carrier
                    self.departureAirportCode = departureAirportCode
                    self.flightNumber = flightNumber
                    self.serviceClass = serviceClass
                    self.stopoverAllowed = stopoverAllowed
                }
            }
        }

        public struct Fuel: Codable, Hashable, Sendable {
            /// Conexxus Payment System Product Code identifying the primary fuel product purchased.
            public var industryProductCode: String?
            /// The quantity of `unit`s of fuel that was dispensed, represented as a decimal string with at most 12 decimal places.
            public var quantityDecimal: String?
            /// The type of fuel that was purchased.
            public var `type`: String?
            /// The units for `quantity_decimal`.
            public var unit: String?
            /// The cost in cents per each unit of fuel, represented as a decimal string with at most 12 decimal places.
            public var unitCostDecimal: String?

            public init(
                industryProductCode: String? = nil,
                quantityDecimal: String? = nil,
                `type`: String? = nil,
                unit: String? = nil,
                unitCostDecimal: String? = nil
            ) {
                self.industryProductCode = industryProductCode
                self.quantityDecimal = quantityDecimal
                self.`type` = `type`
                self.unit = unit
                self.unitCostDecimal = unitCostDecimal
            }
        }

        public struct Lodging: Codable, Hashable, Sendable {
            /// The time of checking into the lodging.
            public var checkInAt: Int?
            /// The number of nights stayed at the lodging.
            public var nights: Int?

            public init(
                checkInAt: Int? = nil,
                nights: Int? = nil
            ) {
                self.checkInAt = checkInAt
                self.nights = nights
            }
        }

        public struct Receipt: Codable, Hashable, Sendable {
            /// The description of the item.
            public var description: String?
            /// The quantity of the item.
            public var quantity: Double?
            /// The total for this line item in cents.
            public var total: Int?
            /// The unit cost of the item in cents.
            public var unitCost: Int?

            public init(
                description: String? = nil,
                quantity: Double? = nil,
                total: Int? = nil,
                unitCost: Int? = nil
            ) {
                self.description = description
                self.quantity = quantity
                self.total = total
                self.unitCost = unitCost
            }
        }
    }

    public struct Treasury: Codable, Hashable, Sendable {
        /// The Treasury ReceivedCredit representing this Issuing transaction if it is a refund.
        public var receivedCredit: String?
        /// The Treasury ReceivedDebit representing this Issuing transaction if it is a capture.
        public var receivedDebit: String?

        public init(
            receivedCredit: String? = nil,
            receivedDebit: String? = nil
        ) {
            self.receivedCredit = receivedCredit
            self.receivedDebit = receivedDebit
        }
    }
}

extension Stripe.Ref.IssuingTransaction: Stripe.ResourceReference {
    public typealias Model = StripeIssuing.Transaction
}
