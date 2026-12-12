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

/// When an issued card is used to make a purchase, an Issuing `Authorization` object is created.
public struct Authorization: Codable, Hashable, Sendable, Identifiable {
    public typealias ID = String
    public let id: ID
    /// String representing the object's type.
    public let object: String
    /// The total amount that was authorized or rejected.
    public var amount: Int?
    /// Detailed breakdown of amount components.
    public var amountDetails: AmountDetails?
    /// Whether the authorization has been approved.
    public var approved: Bool?
    /// How the card details were provided.
    public var authorizationMethod: AuthorizationMethod?
    /// List of balance transactions associated with this authorization.
    public var balanceTransactions: [Stripe.Resource<Stripe.Ref.BalanceTransaction>]?
    @Boxed public var card: IssuingCard?
    /// Whether the card was present at the point of sale for the authorization.
    public var cardPresence: CardPresence?
    /// The cardholder to whom this authorization belongs.
    @Expandable<Stripe.Ref.IssuingCardholder> public var cardholder: String?
    /// Time at which the object was created.
    public var created: Date?
    /// The currency of the cardholder.
    public var currency: Stripe.Currency?
    /// Fleet-specific information for authorizations using Fleet cards.
    public var fleet: Fleet?
    /// Fraud challenges sent to the cardholder, if this authorization was declined for fraud risk reasons.
    public var fraudChallenges: [FraudChallenges]?
    /// Information about fuel that was purchased with this transaction.
    public var fuel: Fuel?
    /// If the object exists in live mode, the value is `true`.
    public var livemode: Bool?
    /// The total amount that was authorized or rejected.
    public var merchantAmount: Int?
    /// The local currency that was presented to the cardholder for the authorization.
    public var merchantCurrency: Stripe.Currency?
    public var merchantData: Stripe.Shared.MerchantData?
    /// Set of key-value pairs that you can attach to an object.
    public var metadata: [String: String]?
    /// Details about the authorization, such as identifiers, set by the card network.
    public var networkData: NetworkData?
    /// The pending authorization request.
    public var pendingRequest: PendingRequest?
    /// History of every time a `pending_request` authorization was approved/declined, either by you directly or by Stripe.
    public var requestHistory: [RequestHistory]?
    /// The current status of the authorization in its lifecycle.
    public var status: Status?
    /// Token object used for this authorization.
    @Expandable<Stripe.Ref.IssuingToken> public var token: String?
    /// List of transactions associated with this authorization.
    public var transactions: [Transaction]?
    /// Treasury details related to this authorization if it was created on a FinancialAccount.
    public var treasury: Treasury?
    public var verificationData: VerificationData?
    /// Whether the authorization bypassed fraud risk checks because the cardholder has previously completed a fraud.
    public var verifiedByFraudChallenge: Bool?
    /// The digital wallet used for this transaction.
    public var wallet: String?

    public init(
        id: ID,
        object: String,
        amount: Int? = nil,
        amountDetails: AmountDetails? = nil,
        approved: Bool? = nil,
        authorizationMethod: AuthorizationMethod? = nil,
        balanceTransactions: [Stripe.Resource<Stripe.Ref.BalanceTransaction>]? = nil,
        card: IssuingCard? = nil,
        cardPresence: CardPresence? = nil,
        cardholder: String? = nil,
        created: Date? = nil,
        currency: Stripe.Currency? = nil,
        fleet: Fleet? = nil,
        fraudChallenges: [FraudChallenges]? = nil,
        fuel: Fuel? = nil,
        livemode: Bool? = nil,
        merchantAmount: Int? = nil,
        merchantCurrency: Stripe.Currency? = nil,
        merchantData: Stripe.Shared.MerchantData? = nil,
        metadata: [String: String]? = nil,
        networkData: NetworkData? = nil,
        pendingRequest: PendingRequest? = nil,
        requestHistory: [RequestHistory]? = nil,
        status: Status? = nil,
        token: String? = nil,
        transactions: [Transaction]? = nil,
        treasury: Treasury? = nil,
        verificationData: VerificationData? = nil,
        verifiedByFraudChallenge: Bool? = nil,
        wallet: String? = nil
    ) {
        self.id = id
        self.object = object
        self.amount = amount
        self.amountDetails = amountDetails
        self.approved = approved
        self.authorizationMethod = authorizationMethod
        self.balanceTransactions = balanceTransactions
        self._card = Boxed(wrappedValue: card)
        self.cardPresence = cardPresence
        self._cardholder = Expandable(id: cardholder)
        self.created = created
        self.currency = currency
        self.fleet = fleet
        self.fraudChallenges = fraudChallenges
        self.fuel = fuel
        self.livemode = livemode
        self.merchantAmount = merchantAmount
        self.merchantCurrency = merchantCurrency
        self.merchantData = merchantData
        self.metadata = metadata
        self.networkData = networkData
        self.pendingRequest = pendingRequest
        self.requestHistory = requestHistory
        self.status = status
        self._token = Expandable(id: token)
        self.transactions = transactions
        self.treasury = treasury
        self.verificationData = verificationData
        self.verifiedByFraudChallenge = verifiedByFraudChallenge
        self.wallet = wallet
    }

    /// How the card details were provided.
    public enum AuthorizationMethod: String, Codable, Hashable, Sendable {
        case chip
        case contactless
        case keyedIn = "keyed_in"
        case online
        case swipe
    }

    /// Whether the card was present at the point of sale for the authorization.
    public enum CardPresence: String, Codable, Hashable, Sendable {
        case notPresent = "not_present"
        case present
    }

    /// The current status of the authorization in its lifecycle.
    public enum Status: String, Codable, Hashable, Sendable {
        case closed
        case expired
        case pending
        case reversed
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

    public struct Fleet: Codable, Hashable, Sendable {
        /// Answers to prompts presented to the cardholder at the point of sale.
        public var cardholderPromptData: CardholderPromptData?
        /// The type of purchase.
        public var purchaseType: PurchaseType?
        /// More information about the total amount.
        public var reportedBreakdown: ReportedBreakdown?
        /// The type of fuel service.
        public var serviceType: ServiceType?

        public init(
            cardholderPromptData: CardholderPromptData? = nil,
            purchaseType: PurchaseType? = nil,
            reportedBreakdown: ReportedBreakdown? = nil,
            serviceType: ServiceType? = nil
        ) {
            self.cardholderPromptData = cardholderPromptData
            self.purchaseType = purchaseType
            self.reportedBreakdown = reportedBreakdown
            self.serviceType = serviceType
        }

        /// The type of purchase.
        public enum PurchaseType: String, Codable, Hashable, Sendable {
            case fuelAndNonFuelPurchase = "fuel_and_non_fuel_purchase"
            case fuelPurchase = "fuel_purchase"
            case nonFuelPurchase = "non_fuel_purchase"
        }

        /// The type of fuel service.
        public enum ServiceType: String, Codable, Hashable, Sendable {
            case fullService = "full_service"
            case nonFuelTransaction = "non_fuel_transaction"
            case selfService = "self_service"
        }

        public struct CardholderPromptData: Codable, Hashable, Sendable {
            /// [Deprecated] An alphanumeric ID, though typical point of sales only support numeric entry.
            public var alphanumericId: String?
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
                alphanumericId: String? = nil,
                driverId: String? = nil,
                odometer: Int? = nil,
                unspecifiedId: String? = nil,
                userId: String? = nil,
                vehicleNumber: String? = nil
            ) {
                self.alphanumericId = alphanumericId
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
                /// Gross fuel amount that should equal Fuel Quantity multiplied by Fuel Unit Cost, inclusive of taxes.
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

    public struct FraudChallenges: Codable, Hashable, Sendable {
        /// The method by which the fraud challenge was delivered to the cardholder.
        public var channel: String?
        /// The status of the fraud challenge.
        public var status: Status?
        /// If the challenge is not deliverable, the reason why.
        public var undeliverableReason: UndeliverableReason?

        public init(
            channel: String? = nil,
            status: Status? = nil,
            undeliverableReason: UndeliverableReason? = nil
        ) {
            self.channel = channel
            self.status = status
            self.undeliverableReason = undeliverableReason
        }

        /// The status of the fraud challenge.
        public enum Status: String, Codable, Hashable, Sendable {
            case expired
            case pending
            case rejected
            case undeliverable
            case verified
        }

        /// If the challenge is not deliverable, the reason why.
        public enum UndeliverableReason: String, Codable, Hashable, Sendable {
            case noPhoneNumber = "no_phone_number"
            case unsupportedPhoneNumber = "unsupported_phone_number"
        }
    }

    public struct Fuel: Codable, Hashable, Sendable {
        /// Conexxus Payment System Product Code identifying the primary fuel product purchased.
        public var industryProductCode: String?
        /// The quantity of `unit`s of fuel that was dispensed, represented as a decimal string with at most 12 decimal places.
        public var quantityDecimal: String?
        /// The type of fuel that was purchased.
        public var `type`: Type?
        /// The units for `quantity_decimal`.
        public var unit: Unit?
        /// The cost in cents per each unit of fuel, represented as a decimal string with at most 12 decimal places.
        public var unitCostDecimal: String?

        public init(
            industryProductCode: String? = nil,
            quantityDecimal: String? = nil,
            `type`: Type? = nil,
            unit: Unit? = nil,
            unitCostDecimal: String? = nil
        ) {
            self.industryProductCode = industryProductCode
            self.quantityDecimal = quantityDecimal
            self.`type` = `type`
            self.unit = unit
            self.unitCostDecimal = unitCostDecimal
        }

        /// The type of fuel that was purchased.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case diesel
            case other
            case unleadedPlus = "unleaded_plus"
            case unleadedRegular = "unleaded_regular"
            case unleadedSuper = "unleaded_super"
        }

        /// The units for `quantity_decimal`.
        public enum Unit: String, Codable, Hashable, Sendable {
            case chargingMinute = "charging_minute"
            case imperialGallon = "imperial_gallon"
            case kilogram
            case kilowattHour = "kilowatt_hour"
            case liter
            case other
            case pound
            case usGallon = "us_gallon"
        }
    }

    public struct NetworkData: Codable, Hashable, Sendable {
        /// Identifier assigned to the acquirer by the card network.
        public var acquiringInstitutionId: String?
        /// The System Trace Audit Number (STAN) is a 6-digit identifier assigned by the acquirer.
        public var systemTraceAuditNumber: String?
        /// Unique identifier for the authorization assigned by the card network used to match subsequent messages, disputes, and.
        public var transactionId: String?

        public init(
            acquiringInstitutionId: String? = nil,
            systemTraceAuditNumber: String? = nil,
            transactionId: String? = nil
        ) {
            self.acquiringInstitutionId = acquiringInstitutionId
            self.systemTraceAuditNumber = systemTraceAuditNumber
            self.transactionId = transactionId
        }
    }

    public struct PendingRequest: Codable, Hashable, Sendable {
        /// The additional amount Stripe will hold if the authorization is approved, in the card's currency and in the smallest.
        public var amount: Int?
        /// Detailed breakdown of amount components.
        public var amountDetails: AmountDetails?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// If set `true`, you may provide amount to control how much to hold for the authorization.
        public var isAmountControllable: Bool?
        /// The amount the merchant is requesting to be authorized in the `merchant_currency`.
        public var merchantAmount: Int?
        /// The local currency the merchant is requesting to authorize.
        public var merchantCurrency: Stripe.Currency?
        /// The card network's estimate of the likelihood that an authorization is fraudulent.
        public var networkRiskScore: Int?

        public init(
            amount: Int? = nil,
            amountDetails: AmountDetails? = nil,
            currency: Stripe.Currency? = nil,
            isAmountControllable: Bool? = nil,
            merchantAmount: Int? = nil,
            merchantCurrency: Stripe.Currency? = nil,
            networkRiskScore: Int? = nil
        ) {
            self.amount = amount
            self.amountDetails = amountDetails
            self.currency = currency
            self.isAmountControllable = isAmountControllable
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.networkRiskScore = networkRiskScore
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
    }

    public struct RequestHistory: Codable, Hashable, Sendable {
        /// The `pending_request.amount` at the time of the request, presented in your card's currency and in the smallest.
        public var amount: Int?
        /// Detailed breakdown of amount components.
        public var amountDetails: AmountDetails?
        /// Whether this request was approved.
        public var approved: Bool?
        /// A code created by Stripe which is shared with the merchant to validate the authorization.
        public var authorizationCode: String?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: String?
        /// The `pending_request.merchant_amount` at the time of the request, presented in the `merchant_currency` and in the.
        public var merchantAmount: Int?
        /// The currency that was collected by the merchant and presented to the cardholder for the authorization.
        public var merchantCurrency: String?
        /// The card network's estimate of the likelihood that an authorization is fraudulent.
        public var networkRiskScore: Int?
        /// When an authorization is approved or declined by you or by Stripe, this field provides additional detail on the.
        public var reason: Reason?
        /// If the `request_history.reason` is `webhook_error` because the direct webhook response is invalid (for example.
        public var reasonMessage: String?
        /// Time when the card network received an authorization request from the acquirer in UTC.
        public var requestedAt: Date?

        public init(
            amount: Int? = nil,
            amountDetails: AmountDetails? = nil,
            approved: Bool? = nil,
            authorizationCode: String? = nil,
            created: Date? = nil,
            currency: String? = nil,
            merchantAmount: Int? = nil,
            merchantCurrency: String? = nil,
            networkRiskScore: Int? = nil,
            reason: Reason? = nil,
            reasonMessage: String? = nil,
            requestedAt: Date? = nil
        ) {
            self.amount = amount
            self.amountDetails = amountDetails
            self.approved = approved
            self.authorizationCode = authorizationCode
            self.created = created
            self.currency = currency
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.networkRiskScore = networkRiskScore
            self.reason = reason
            self.reasonMessage = reasonMessage
            self.requestedAt = requestedAt
        }

        /// When an authorization is approved or declined by you or by Stripe, this field provides additional detail on the.
        public enum Reason: String, Codable, Hashable, Sendable {
            case accountDisabled = "account_disabled"
            case cardActive = "card_active"
            case cardCanceled = "card_canceled"
            case cardExpired = "card_expired"
            case cardInactive = "card_inactive"
            case cardholderBlocked = "cardholder_blocked"
            case cardholderInactive = "cardholder_inactive"
            case cardholderVerificationRequired = "cardholder_verification_required"
            case insecureAuthorizationMethod = "insecure_authorization_method"
            case insufficientFunds = "insufficient_funds"
            case networkFallback = "network_fallback"
            case notAllowed = "not_allowed"
            case pinBlocked = "pin_blocked"
            case spendingControls = "spending_controls"
            case stripeInternalError = "stripe_internal_error"
            case suspectedFraud = "suspected_fraud"
            case verificationFailed = "verification_failed"
            case webhookApproved = "webhook_approved"
            case webhookDeclined = "webhook_declined"
            case webhookError = "webhook_error"
            case webhookTimeout = "webhook_timeout"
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
    }

    public struct Treasury: Codable, Hashable, Sendable {
        /// The array of ReceivedCredits associated with this authorization.
        public var receivedCredits: [String]?
        /// The array of ReceivedDebits associated with this authorization.
        public var receivedDebits: [String]?
        /// The Treasury Transaction associated with this authorization.
        public var transaction: String?

        public init(
            receivedCredits: [String]? = nil,
            receivedDebits: [String]? = nil,
            transaction: String? = nil
        ) {
            self.receivedCredits = receivedCredits
            self.receivedDebits = receivedDebits
            self.transaction = transaction
        }
    }

    public struct VerificationData: Codable, Hashable, Sendable {
        /// Whether the cardholder provided an address first line and if it matched the cardholder’s `billing.address.line1`.
        public var addressLine1Check: AddressLine1Check?
        /// Whether the cardholder provided a postal code and if it matched the cardholder’s `billing.address.postal_code`.
        public var addressPostalCodeCheck: AddressPostalCodeCheck?
        /// The exemption applied to this authorization.
        public var authenticationExemption: AuthenticationExemption?
        /// Whether the cardholder provided a CVC and if it matched Stripe’s record.
        public var cvcCheck: CvcCheck?
        /// Whether the cardholder provided an expiry date and if it matched Stripe’s record.
        public var expiryCheck: ExpiryCheck?
        /// The postal code submitted as part of the authorization used for postal code verification.
        public var postalCode: String?
        /// 3D Secure details.
        public var threeDSecure: ThreeDSecure?

        public init(
            addressLine1Check: AddressLine1Check? = nil,
            addressPostalCodeCheck: AddressPostalCodeCheck? = nil,
            authenticationExemption: AuthenticationExemption? = nil,
            cvcCheck: CvcCheck? = nil,
            expiryCheck: ExpiryCheck? = nil,
            postalCode: String? = nil,
            threeDSecure: ThreeDSecure? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.authenticationExemption = authenticationExemption
            self.cvcCheck = cvcCheck
            self.expiryCheck = expiryCheck
            self.postalCode = postalCode
            self.threeDSecure = threeDSecure
        }

        /// Whether the cardholder provided an address first line and if it matched the cardholder’s `billing.address.line1`.
        public enum AddressLine1Check: String, Codable, Hashable, Sendable {
            case match
            case mismatch
            case notProvided = "not_provided"
        }

        /// Whether the cardholder provided a postal code and if it matched the cardholder’s `billing.address.postal_code`.
        public enum AddressPostalCodeCheck: String, Codable, Hashable, Sendable {
            case match
            case mismatch
            case notProvided = "not_provided"
        }

        /// Whether the cardholder provided a CVC and if it matched Stripe’s record.
        public enum CvcCheck: String, Codable, Hashable, Sendable {
            case match
            case mismatch
            case notProvided = "not_provided"
        }

        /// Whether the cardholder provided an expiry date and if it matched Stripe’s record.
        public enum ExpiryCheck: String, Codable, Hashable, Sendable {
            case match
            case mismatch
            case notProvided = "not_provided"
        }

        public struct AuthenticationExemption: Codable, Hashable, Sendable {
            /// The entity that requested the exemption, either the acquiring merchant or the Issuing user.
            public var claimedBy: ClaimedBy?
            /// The specific exemption claimed for this authorization.
            public var `type`: Type?

            public init(
                claimedBy: ClaimedBy? = nil,
                `type`: Type? = nil
            ) {
                self.claimedBy = claimedBy
                self.`type` = `type`
            }

            /// The entity that requested the exemption, either the acquiring merchant or the Issuing user.
            public enum ClaimedBy: String, Codable, Hashable, Sendable {
                case acquirer
                case issuer
            }

            /// The specific exemption claimed for this authorization.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case lowValueTransaction = "low_value_transaction"
                case transactionRiskAnalysis = "transaction_risk_analysis"
                case unknown
            }
        }

        public struct ThreeDSecure: Codable, Hashable, Sendable {
            /// The outcome of the 3D Secure authentication request.
            public var result: Result?

            public init(
                result: Result? = nil
            ) {
                self.result = result
            }

            /// The outcome of the 3D Secure authentication request.
            public enum Result: String, Codable, Hashable, Sendable {
                case attemptAcknowledged = "attempt_acknowledged"
                case authenticated
                case failed
                case required
            }
        }
    }
}

extension Stripe.Ref.IssuingAuthorization: Stripe.ResourceReference {
    public typealias Model = StripeIssuing.Authorization
}
