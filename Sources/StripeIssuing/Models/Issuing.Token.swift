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

extension Stripe.Issuing {
    /// An issuing token object is created when an issued card is added to a digital wallet.
    public struct Token: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Card associated with this token.
        @Expandable<Stripe.Ref.IssuingCard> public var card: String?
        /// Time at which the object was created.
        public var created: Date?
        /// The hashed ID derived from the device ID from the card network associated with the token.
        public var deviceFingerprint: String?
        /// The last four digits of the token.
        public var last4: String?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The token service provider / card network associated with the token.
        public var network: Network?
        public var networkData: NetworkData?
        /// Time at which the token was last updated by the card network.
        public var networkUpdatedAt: Date?
        /// The usage state of the token.
        public var status: Status?
        /// The digital wallet for this token, if one was used.
        public var walletProvider: WalletProvider?

        public init(
            id: ID,
            object: String,
            card: String? = nil,
            created: Date? = nil,
            deviceFingerprint: String? = nil,
            last4: String? = nil,
            livemode: Bool? = nil,
            network: Network? = nil,
            networkData: NetworkData? = nil,
            networkUpdatedAt: Date? = nil,
            status: Status? = nil,
            walletProvider: WalletProvider? = nil
        ) {
            self.id = id
            self.object = object
            self._card = Expandable(id: card)
            self.created = created
            self.deviceFingerprint = deviceFingerprint
            self.last4 = last4
            self.livemode = livemode
            self.network = network
            self.networkData = networkData
            self.networkUpdatedAt = networkUpdatedAt
            self.status = status
            self.walletProvider = walletProvider
        }

        /// The token service provider / card network associated with the token.
        public enum Network: String, Codable, Hashable, Sendable {
            case mastercard
            case visa
        }

        /// The usage state of the token.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case deleted
            case requested
            case suspended
        }

        /// The digital wallet for this token, if one was used.
        public enum WalletProvider: String, Codable, Hashable, Sendable {
            case applePay = "apple_pay"
            case googlePay = "google_pay"
            case samsungPay = "samsung_pay"
        }

        public struct NetworkData: Codable, Hashable, Sendable {
            public var device: Device?
            public var mastercard: Mastercard?
            /// The network that the token is associated with.
            public var `type`: Type?
            public var visa: Visa?
            public var walletProvider: WalletProvider?

            public init(
                device: Device? = nil,
                mastercard: Mastercard? = nil,
                `type`: Type? = nil,
                visa: Visa? = nil,
                walletProvider: WalletProvider? = nil
            ) {
                self.device = device
                self.mastercard = mastercard
                self.`type` = `type`
                self.visa = visa
                self.walletProvider = walletProvider
            }

            /// The network that the token is associated with.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case mastercard
                case visa
            }

            public struct Device: Codable, Hashable, Sendable {
                /// An obfuscated ID derived from the device ID.
                public var deviceFingerprint: String?
                /// The IP address of the device at provisioning time.
                public var ipAddress: String?
                /// The geographic latitude/longitude coordinates of the device at provisioning time.
                public var location: String?
                /// The name of the device used for tokenization.
                public var name: String?
                /// The phone number of the device used for tokenization.
                public var phoneNumber: String?
                /// The type of device used for tokenization.
                public var `type`: Type?

                public init(
                    deviceFingerprint: String? = nil,
                    ipAddress: String? = nil,
                    location: String? = nil,
                    name: String? = nil,
                    phoneNumber: String? = nil,
                    `type`: Type? = nil
                ) {
                    self.deviceFingerprint = deviceFingerprint
                    self.ipAddress = ipAddress
                    self.location = location
                    self.name = name
                    self.phoneNumber = phoneNumber
                    self.`type` = `type`
                }

                /// The type of device used for tokenization.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case other
                    case phone
                    case watch
                }
            }

            public struct Mastercard: Codable, Hashable, Sendable {
                /// A unique reference ID from Mastercard to represent the card account number.
                public var cardReferenceId: String?
                /// The network-unique identifier for the token.
                public var tokenReferenceId: String?
                /// The ID of the entity requesting tokenization, specific to Mastercard.
                public var tokenRequestorId: String?
                /// The name of the entity requesting tokenization, if known.
                public var tokenRequestorName: String?

                public init(
                    cardReferenceId: String? = nil,
                    tokenReferenceId: String? = nil,
                    tokenRequestorId: String? = nil,
                    tokenRequestorName: String? = nil
                ) {
                    self.cardReferenceId = cardReferenceId
                    self.tokenReferenceId = tokenReferenceId
                    self.tokenRequestorId = tokenRequestorId
                    self.tokenRequestorName = tokenRequestorName
                }
            }

            public struct Visa: Codable, Hashable, Sendable {
                /// A unique reference ID from Visa to represent the card account number.
                public var cardReferenceId: String?
                /// The network-unique identifier for the token.
                public var tokenReferenceId: String?
                /// The ID of the entity requesting tokenization, specific to Visa.
                public var tokenRequestorId: String?
                /// Degree of risk associated with the token between `01` and `99`, with higher number indicating higher risk.
                public var tokenRiskScore: String?

                public init(
                    cardReferenceId: String? = nil,
                    tokenReferenceId: String? = nil,
                    tokenRequestorId: String? = nil,
                    tokenRiskScore: String? = nil
                ) {
                    self.cardReferenceId = cardReferenceId
                    self.tokenReferenceId = tokenReferenceId
                    self.tokenRequestorId = tokenRequestorId
                    self.tokenRiskScore = tokenRiskScore
                }
            }

            public struct WalletProvider: Codable, Hashable, Sendable {
                /// The wallet provider-given account ID of the digital wallet the token belongs to.
                public var accountId: String?
                /// An evaluation on the trustworthiness of the wallet account between 1 and 5.
                public var accountTrustScore: Int?
                /// The method used for tokenizing a card.
                public var cardNumberSource: CardNumberSource?
                public var cardholderAddress: CardholderAddress?
                /// The name of the cardholder tokenizing the card.
                public var cardholderName: String?
                /// An evaluation on the trustworthiness of the device.
                public var deviceTrustScore: Int?
                /// The hashed email address of the cardholder's account with the wallet provider.
                public var hashedAccountEmailAddress: String?
                /// The reasons for suggested tokenization given by the card network.
                public var reasonCodes: [ReasonCodes]?
                /// The recommendation on responding to the tokenization request.
                public var suggestedDecision: SuggestedDecision?
                /// The version of the standard for mapping reason codes followed by the wallet provider.
                public var suggestedDecisionVersion: String?

                public init(
                    accountId: String? = nil,
                    accountTrustScore: Int? = nil,
                    cardNumberSource: CardNumberSource? = nil,
                    cardholderAddress: CardholderAddress? = nil,
                    cardholderName: String? = nil,
                    deviceTrustScore: Int? = nil,
                    hashedAccountEmailAddress: String? = nil,
                    reasonCodes: [ReasonCodes]? = nil,
                    suggestedDecision: SuggestedDecision? = nil,
                    suggestedDecisionVersion: String? = nil
                ) {
                    self.accountId = accountId
                    self.accountTrustScore = accountTrustScore
                    self.cardNumberSource = cardNumberSource
                    self.cardholderAddress = cardholderAddress
                    self.cardholderName = cardholderName
                    self.deviceTrustScore = deviceTrustScore
                    self.hashedAccountEmailAddress = hashedAccountEmailAddress
                    self.reasonCodes = reasonCodes
                    self.suggestedDecision = suggestedDecision
                    self.suggestedDecisionVersion = suggestedDecisionVersion
                }

                /// The method used for tokenizing a card.
                public enum CardNumberSource: String, Codable, Hashable, Sendable {
                    case app
                    case manual
                    case onFile = "on_file"
                    case other
                }

                public enum ReasonCodes: String, Codable, Hashable, Sendable {
                    case accountCardTooNew = "account_card_too_new"
                    case accountRecentlyChanged = "account_recently_changed"
                    case accountTooNew = "account_too_new"
                    case accountTooNewSinceLaunch = "account_too_new_since_launch"
                    case additionalDevice = "additional_device"
                    case dataExpired = "data_expired"
                    case deferIdVDecision = "defer_id_v_decision"
                    case deviceRecentlyLost = "device_recently_lost"
                    case goodActivityHistory = "good_activity_history"
                    case hasSuspendedTokens = "has_suspended_tokens"
                    case highRisk = "high_risk"
                    case inactiveAccount = "inactive_account"
                    case longAccountTenure = "long_account_tenure"
                    case lowAccountScore = "low_account_score"
                    case lowDeviceScore = "low_device_score"
                    case lowPhoneNumberScore = "low_phone_number_score"
                    case networkServiceError = "network_service_error"
                    case outsideHomeTerritory = "outside_home_territory"
                    case provisioningCardholderMismatch = "provisioning_cardholder_mismatch"
                    case provisioningDeviceAndCardholderMismatch = "provisioning_device_and_cardholder_mismatch"
                    case provisioningDeviceMismatch = "provisioning_device_mismatch"
                    case sameDeviceNoPriorAuthentication = "same_device_no_prior_authentication"
                    case sameDeviceSuccessfulPriorAuthentication = "same_device_successful_prior_authentication"
                    case softwareUpdate = "software_update"
                    case suspiciousActivity = "suspicious_activity"
                    case tooManyDifferentCardholders = "too_many_different_cardholders"
                    case tooManyRecentAttempts = "too_many_recent_attempts"
                    case tooManyRecentTokens = "too_many_recent_tokens"
                }

                /// The recommendation on responding to the tokenization request.
                public enum SuggestedDecision: String, Codable, Hashable, Sendable {
                    case approve
                    case decline
                    case requireAuth = "require_auth"
                }

                public struct CardholderAddress: Codable, Hashable, Sendable {
                    /// The street address of the cardholder tokenizing the card.
                    public var line1: String?
                    /// The postal code of the cardholder tokenizing the card.
                    public var postalCode: String?

                    public init(
                        line1: String? = nil,
                        postalCode: String? = nil
                    ) {
                        self.line1 = line1
                        self.postalCode = postalCode
                    }
                }
            }
        }
    }
}

extension Stripe.Ref.IssuingToken: Stripe.ResourceReference {
    public typealias Model = Stripe.Issuing.Token
}
