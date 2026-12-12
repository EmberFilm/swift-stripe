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

extension Stripe.Terminal.Readers {
    /// A Reader represents a physical device for accepting payment details.
    public struct Reader: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// The most recent action performed by the reader.
        public var action: Action?
        /// The current software version of the reader.
        public var deviceSwVersion: String?
        /// Device type of the reader.
        public var deviceType: DeviceType?
        /// The local IP address of the reader.
        public var ipAddress: String?
        /// Custom label given to the reader for easier identification.
        public var label: String?
        /// The last time this reader reported to Stripe backend.
        public var lastSeenAt: Date?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// The location identifier of the reader.
        @Expandable<Stripe.Ref.TerminalLocation> public var location: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Serial number of the reader.
        public var serialNumber: String?
        /// The networking status of the reader.
        public var status: Status?

        public init(
            id: ID,
            object: String,
            action: Action? = nil,
            deviceSwVersion: String? = nil,
            deviceType: DeviceType? = nil,
            ipAddress: String? = nil,
            label: String? = nil,
            lastSeenAt: Date? = nil,
            livemode: Bool? = nil,
            location: String? = nil,
            metadata: [String: String]? = nil,
            serialNumber: String? = nil,
            status: Status? = nil
        ) {
            self.id = id
            self.object = object
            self.action = action
            self.deviceSwVersion = deviceSwVersion
            self.deviceType = deviceType
            self.ipAddress = ipAddress
            self.label = label
            self.lastSeenAt = lastSeenAt
            self.livemode = livemode
            self._location = Expandable(id: location)
            self.metadata = metadata
            self.serialNumber = serialNumber
            self.status = status
        }

        /// Device type of the reader.
        public enum DeviceType: String, Codable, Hashable, Sendable {
            case bbposChipper2x = "bbpos_chipper2x"
            case bbposWisepad3 = "bbpos_wisepad3"
            case bbposWiseposE = "bbpos_wisepos_e"
            case mobilePhoneReader = "mobile_phone_reader"
            case simulatedStripeS700 = "simulated_stripe_s700"
            case simulatedStripeS710 = "simulated_stripe_s710"
            case simulatedStripeT600 = "simulated_stripe_t600"
            case simulatedVerifoneM425 = "simulated_verifone_m425"
            case simulatedVerifoneP630 = "simulated_verifone_p630"
            case simulatedVerifoneUx700 = "simulated_verifone_ux700"
            case simulatedVerifoneV660p = "simulated_verifone_v660p"
            case simulatedWiseposE = "simulated_wisepos_e"
            case stripeM2 = "stripe_m2"
            case stripeS700 = "stripe_s700"
            case stripeS700Devkit = "stripe_s700_devkit"
            case stripeS710 = "stripe_s710"
            case stripeS710Devkit = "stripe_s710_devkit"
            case stripeT600 = "stripe_t600"
            case stripeT600Devkit = "stripe_t600_devkit"
            case verifoneP400 = "verifone_P400"
            case verifoneM425 = "verifone_m425"
            case verifoneP630 = "verifone_p630"
            case verifoneUx700 = "verifone_ux700"
            case verifoneUx700Devkit = "verifone_ux700_devkit"
            case verifoneV660p = "verifone_v660p"
            case verifoneV660pDevkit = "verifone_v660p_devkit"
        }

        /// The networking status of the reader.
        public enum Status: String, Codable, Hashable, Sendable {
            case offline
            case online
        }

        /// Represents an action performed by the reader.
        public struct Action: Codable, Hashable, Sendable {
            /// The reader action failed due to an API error.
            public var apiError: Stripe.Shared.ApiErrors?
            /// Failure code, only set if status is `failed`.
            public var failureCode: String?
            /// Detailed failure message, only set if status is `failed`.
            public var failureMessage: String?
            /// Status of the action performed by the reader.
            public var status: Status?
            /// Type of action performed by the reader.
            public var `type`: Type?
            /// The payload `type` selects.
            public var details: Details

            fileprivate enum CodingKeys: String, CodingKey {
                case apiError
                case failureCode
                case failureMessage
                case status
                case `type`
                case collectInputs
                case collectPaymentMethod
                case confirmPaymentIntent
                case printContent
                case processPaymentIntent
                case processSetupIntent
                case refundPayment
                case setReaderDisplay
            }

            public init(
                apiError: Stripe.Shared.ApiErrors? = nil,
                failureCode: String? = nil,
                failureMessage: String? = nil,
                status: Status? = nil,
                `type`: Type? = nil,
                details: Details
            ) {
                self.apiError = apiError
                self.failureCode = failureCode
                self.failureMessage = failureMessage
                self.status = status
                self.`type` = `type`
                self.details = details
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.apiError = try container.decodeIfPresent(Stripe.Shared.ApiErrors.self, forKey: .apiError)
                self.failureCode = try container.decodeIfPresent(String.self, forKey: .failureCode)
                self.failureMessage = try container.decodeIfPresent(String.self, forKey: .failureMessage)
                self.status = try container.decodeIfPresent(Status.self, forKey: .status)
                self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
                self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encodeIfPresent(apiError, forKey: .apiError)
                try container.encodeIfPresent(failureCode, forKey: .failureCode)
                try container.encodeIfPresent(failureMessage, forKey: .failureMessage)
                try container.encodeIfPresent(status, forKey: .status)
                try container.encodeIfPresent(`type`, forKey: .`type`)
                try details.encode(into: &container)
            }

            /// Status of the action performed by the reader.
            public enum Status: String, Codable, Hashable, Sendable {
                case failed
                case inProgress = "in_progress"
                case succeeded
            }

            /// Type of action performed by the reader.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case collectInputs = "collect_inputs"
                case collectPaymentMethod = "collect_payment_method"
                case confirmPaymentIntent = "confirm_payment_intent"
                case printContent = "print_content"
                case processPaymentIntent = "process_payment_intent"
                case processSetupIntent = "process_setup_intent"
                case refundPayment = "refund_payment"
                case setReaderDisplay = "set_reader_display"
            }

            /// Represents a reader action to collect customer inputs.
            public struct CollectInputs: Codable, Hashable, Sendable {
                /// List of inputs to be collected.
                public var inputs: [Inputs]?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?

                public init(
                    inputs: [Inputs]? = nil,
                    metadata: [String: String]? = nil
                ) {
                    self.inputs = inputs
                    self.metadata = metadata
                }

                /// Represents an input to be collected using the reader.
                public struct Inputs: Codable, Hashable, Sendable {
                    /// Default text of input being collected.
                    public var customText: CustomText?
                    /// Indicate that this input is required, disabling the skip button.
                    public var required: Bool?
                    /// Indicate that this input was skipped by the user.
                    public var skipped: Bool?
                    /// List of toggles being collected.
                    public var toggles: [Toggles]?
                    /// Type of input being collected.
                    public var `type`: Type?
                    /// The payload `type` selects.
                    public var details: Details

                    fileprivate enum CodingKeys: String, CodingKey {
                        case customText
                        case required
                        case skipped
                        case toggles
                        case `type`
                        case email
                        case numeric
                        case phone
                        case selection
                        case signature
                        case text
                    }

                    public init(
                        customText: CustomText? = nil,
                        required: Bool? = nil,
                        skipped: Bool? = nil,
                        toggles: [Toggles]? = nil,
                        `type`: Type? = nil,
                        details: Details
                    ) {
                        self.customText = customText
                        self.required = required
                        self.skipped = skipped
                        self.toggles = toggles
                        self.`type` = `type`
                        self.details = details
                    }

                    public init(from decoder: any Decoder) throws {
                        let container = try decoder.container(keyedBy: CodingKeys.self)
                        self.customText = try container.decodeIfPresent(CustomText.self, forKey: .customText)
                        self.required = try container.decodeIfPresent(Bool.self, forKey: .required)
                        self.skipped = try container.decodeIfPresent(Bool.self, forKey: .skipped)
                        self.toggles = try container.decodeIfPresent([Toggles].self, forKey: .toggles)
                        self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
                        self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
                    }

                    public func encode(to encoder: any Encoder) throws {
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encodeIfPresent(customText, forKey: .customText)
                        try container.encodeIfPresent(required, forKey: .required)
                        try container.encodeIfPresent(skipped, forKey: .skipped)
                        try container.encodeIfPresent(toggles, forKey: .toggles)
                        try container.encodeIfPresent(`type`, forKey: .`type`)
                        try details.encode(into: &container)
                    }

                    /// Type of input being collected.
                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case email
                        case numeric
                        case phone
                        case selection
                        case signature
                        case text
                    }

                    /// Represents custom text to be displayed when collecting the input using a reader.
                    public struct CustomText: Codable, Hashable, Sendable {
                        /// Customize the default description for this input.
                        public var description: String?
                        /// Customize the default label for this input's skip button.
                        public var skipButton: String?
                        /// Customize the default label for this input's submit button.
                        public var submitButton: String?
                        /// Customize the default title for this input.
                        public var title: String?

                        public init(
                            description: String? = nil,
                            skipButton: String? = nil,
                            submitButton: String? = nil,
                            title: String? = nil
                        ) {
                            self.description = description
                            self.skipButton = skipButton
                            self.submitButton = submitButton
                            self.title = title
                        }
                    }

                    /// Information about a email being collected using a reader.
                    public struct Email: Codable, Hashable, Sendable {
                        /// The collected email address.
                        public var value: String?

                        public init(
                            value: String? = nil
                        ) {
                            self.value = value
                        }
                    }

                    /// Information about a number being collected using a reader.
                    public struct Numeric: Codable, Hashable, Sendable {
                        /// The collected number.
                        public var value: String?

                        public init(
                            value: String? = nil
                        ) {
                            self.value = value
                        }
                    }

                    /// Information about a phone number being collected using a reader.
                    public struct Phone: Codable, Hashable, Sendable {
                        /// The collected phone number.
                        public var value: String?

                        public init(
                            value: String? = nil
                        ) {
                            self.value = value
                        }
                    }

                    /// Information about a selection being collected using a reader.
                    public struct Selection: Codable, Hashable, Sendable, Identifiable {
                        public typealias ID = String
                        public let id: ID
                        /// List of possible choices to be selected.
                        public var choices: [Choices]?
                        /// The text of the selected choice.
                        public var text: String?

                        public init(
                            id: ID,
                            choices: [Choices]? = nil,
                            text: String? = nil
                        ) {
                            self.id = id
                            self.choices = choices
                            self.text = text
                        }

                        /// Choice to be selected on a Reader.
                        public struct Choices: Codable, Hashable, Sendable, Identifiable {
                            public typealias ID = String
                            public let id: ID
                            /// The button style for the choice.
                            public var style: Style?
                            /// The text to be selected.
                            public var text: String?

                            public init(
                                id: ID,
                                style: Style? = nil,
                                text: String? = nil
                            ) {
                                self.id = id
                                self.style = style
                                self.text = text
                            }

                            /// The button style for the choice.
                            public enum Style: String, Codable, Hashable, Sendable {
                                case primary
                                case secondary
                            }
                        }
                    }

                    /// Information about a signature being collected using a reader.
                    public struct Signature: Codable, Hashable, Sendable {
                        /// The File ID of a collected signature image.
                        public var value: String?

                        public init(
                            value: String? = nil
                        ) {
                            self.value = value
                        }
                    }

                    /// Information about text being collected using a reader.
                    public struct Text: Codable, Hashable, Sendable {
                        /// The collected text value.
                        public var value: String?

                        public init(
                            value: String? = nil
                        ) {
                            self.value = value
                        }
                    }

                    /// Information about an input's toggle.
                    public struct Toggles: Codable, Hashable, Sendable {
                        /// The toggle's default value.
                        public var defaultValue: DefaultValue?
                        /// The toggle's description text.
                        public var description: String?
                        /// The toggle's title text.
                        public var title: String?
                        /// The toggle's collected value.
                        public var value: Value?

                        public init(
                            defaultValue: DefaultValue? = nil,
                            description: String? = nil,
                            title: String? = nil,
                            value: Value? = nil
                        ) {
                            self.defaultValue = defaultValue
                            self.description = description
                            self.title = title
                            self.value = value
                        }

                        /// The toggle's default value.
                        public enum DefaultValue: String, Codable, Hashable, Sendable {
                            case disabled
                            case enabled
                        }

                        /// The toggle's collected value.
                        public enum Value: String, Codable, Hashable, Sendable {
                            case disabled
                            case enabled
                        }
                    }

                    /// The payload `type` selects; `unknown` carries a type this package does not model.
                    public indirect enum Details: Hashable, Sendable {
                        case email(Email)
                        case numeric(Numeric)
                        case phone(Phone)
                        case selection(Selection)
                        case signature(Signature)
                        case text(Text)
                        case unknown(type: String)

                        public var email: Email? {
                            if case .email(let value) = self { return value }
                            return nil
                        }
                        public var numeric: Numeric? {
                            if case .numeric(let value) = self { return value }
                            return nil
                        }
                        public var phone: Phone? {
                            if case .phone(let value) = self { return value }
                            return nil
                        }
                        public var selection: Selection? {
                            if case .selection(let value) = self { return value }
                            return nil
                        }
                        public var signature: Signature? {
                            if case .signature(let value) = self { return value }
                            return nil
                        }
                        public var text: Text? {
                            if case .text(let value) = self { return value }
                            return nil
                        }

                        fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                            switch type {
                            case "email":
                                if let value = try container.decodeIfPresent(Email.self, forKey: .email) {
                                    self = .email(value)
                                } else {
                                    self = .unknown(type: type)
                                }
                            case "numeric":
                                if let value = try container.decodeIfPresent(Numeric.self, forKey: .numeric) {
                                    self = .numeric(value)
                                } else {
                                    self = .unknown(type: type)
                                }
                            case "phone":
                                if let value = try container.decodeIfPresent(Phone.self, forKey: .phone) {
                                    self = .phone(value)
                                } else {
                                    self = .unknown(type: type)
                                }
                            case "selection":
                                if let value = try container.decodeIfPresent(Selection.self, forKey: .selection) {
                                    self = .selection(value)
                                } else {
                                    self = .unknown(type: type)
                                }
                            case "signature":
                                if let value = try container.decodeIfPresent(Signature.self, forKey: .signature) {
                                    self = .signature(value)
                                } else {
                                    self = .unknown(type: type)
                                }
                            case "text":
                                if let value = try container.decodeIfPresent(Text.self, forKey: .text) {
                                    self = .text(value)
                                } else {
                                    self = .unknown(type: type)
                                }
                            default: self = .unknown(type: type)
                            }
                        }

                        fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                            switch self {
                            case .email(let value): try container.encode(value, forKey: .email)
                            case .numeric(let value): try container.encode(value, forKey: .numeric)
                            case .phone(let value): try container.encode(value, forKey: .phone)
                            case .selection(let value): try container.encode(value, forKey: .selection)
                            case .signature(let value): try container.encode(value, forKey: .signature)
                            case .text(let value): try container.encode(value, forKey: .text)
                            default: break
                            }
                        }
                    }
                }
            }

            /// Represents a reader action to collect a payment method.
            public struct CollectPaymentMethod: Codable, Hashable, Sendable {
                public var collectConfig: CollectConfig?
                /// Most recent PaymentIntent processed by the reader.
                @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?
                public var paymentMethod: Stripe.Resource<Stripe.Ref.PaymentMethod>?

                public init(
                    collectConfig: CollectConfig? = nil,
                    paymentIntent: String? = nil,
                    paymentMethod: Stripe.Resource<Stripe.Ref.PaymentMethod>? = nil
                ) {
                    self.collectConfig = collectConfig
                    self._paymentIntent = Expandable(id: paymentIntent)
                    self.paymentMethod = paymentMethod
                }

                /// Represents a per-transaction override of a reader configuration.
                public struct CollectConfig: Codable, Hashable, Sendable {
                    /// Enable customer-initiated cancellation when processing this payment.
                    public var enableCustomerCancellation: Bool?
                    /// Override showing a tipping selection screen on this transaction.
                    public var skipTipping: Bool?
                    public var tipping: Tipping?

                    public init(
                        enableCustomerCancellation: Bool? = nil,
                        skipTipping: Bool? = nil,
                        tipping: Tipping? = nil
                    ) {
                        self.enableCustomerCancellation = enableCustomerCancellation
                        self.skipTipping = skipTipping
                        self.tipping = tipping
                    }

                    /// Represents a per-transaction tipping configuration.
                    public struct Tipping: Codable, Hashable, Sendable {
                        /// Amount used to calculate tip suggestions on tipping selection screen for this transaction.
                        public var amountEligible: Int?

                        public init(
                            amountEligible: Int? = nil
                        ) {
                            self.amountEligible = amountEligible
                        }
                    }
                }
            }

            /// Represents a reader action to confirm a payment.
            public struct ConfirmPaymentIntent: Codable, Hashable, Sendable {
                public var confirmConfig: ConfirmConfig?
                /// Most recent PaymentIntent processed by the reader.
                @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?

                public init(
                    confirmConfig: ConfirmConfig? = nil,
                    paymentIntent: String? = nil
                ) {
                    self.confirmConfig = confirmConfig
                    self._paymentIntent = Expandable(id: paymentIntent)
                }

                /// Represents a per-transaction override of a reader configuration.
                public struct ConfirmConfig: Codable, Hashable, Sendable {
                    /// If the customer doesn't abandon authenticating the payment, they're redirected to this URL after completion.
                    public var returnUrl: String?

                    public init(
                        returnUrl: String? = nil
                    ) {
                        self.returnUrl = returnUrl
                    }
                }
            }

            /// Represents a reader action to print content.
            public struct PrintContent: Codable, Hashable, Sendable {
                public var image: Image?
                /// The type of content to print.
                public var `type`: String?

                public init(
                    image: Image? = nil,
                    `type`: String? = nil
                ) {
                    self.image = image
                    self.`type` = `type`
                }

                /// Metadata of an uploaded file.
                public struct Image: Codable, Hashable, Sendable {
                    /// Creation time of the object (in seconds since the Unix epoch).
                    public var createdAt: Date?
                    /// The original name of the uploaded file (e.g.
                    public var filename: String?
                    /// The size (in bytes) of the uploaded file.
                    public var size: Int?
                    /// The format of the uploaded file.
                    public var `type`: String?

                    public init(
                        createdAt: Date? = nil,
                        filename: String? = nil,
                        size: Int? = nil,
                        `type`: String? = nil
                    ) {
                        self.createdAt = createdAt
                        self.filename = filename
                        self.size = size
                        self.`type` = `type`
                    }
                }
            }

            /// Represents a reader action to process a payment intent.
            public struct ProcessPaymentIntent: Codable, Hashable, Sendable {
                /// Most recent PaymentIntent processed by the reader.
                @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?
                public var processConfig: ProcessConfig?

                public init(
                    paymentIntent: String? = nil,
                    processConfig: ProcessConfig? = nil
                ) {
                    self._paymentIntent = Expandable(id: paymentIntent)
                    self.processConfig = processConfig
                }

                /// Represents a per-transaction override of a reader configuration.
                public struct ProcessConfig: Codable, Hashable, Sendable {
                    /// Enable customer-initiated cancellation when processing this payment.
                    public var enableCustomerCancellation: Bool?
                    /// If the customer doesn't abandon authenticating the payment, they're redirected to this URL after completion.
                    public var returnUrl: String?
                    /// Override showing a tipping selection screen on this transaction.
                    public var skipTipping: Bool?
                    public var tipping: Tipping?

                    public init(
                        enableCustomerCancellation: Bool? = nil,
                        returnUrl: String? = nil,
                        skipTipping: Bool? = nil,
                        tipping: Tipping? = nil
                    ) {
                        self.enableCustomerCancellation = enableCustomerCancellation
                        self.returnUrl = returnUrl
                        self.skipTipping = skipTipping
                        self.tipping = tipping
                    }

                    /// Represents a per-transaction tipping configuration.
                    public struct Tipping: Codable, Hashable, Sendable {
                        /// Amount used to calculate tip suggestions on tipping selection screen for this transaction.
                        public var amountEligible: Int?

                        public init(
                            amountEligible: Int? = nil
                        ) {
                            self.amountEligible = amountEligible
                        }
                    }
                }
            }

            /// Represents a reader action to process a setup intent.
            public struct ProcessSetupIntent: Codable, Hashable, Sendable {
                /// ID of a card PaymentMethod generated from the card_present PaymentMethod that may be attached to a Customer for.
                public var generatedCard: String?
                public var processConfig: ProcessConfig?
                /// Most recent SetupIntent processed by the reader.
                @Expandable<Stripe.Ref.SetupIntent> public var setupIntent: String?

                public init(
                    generatedCard: String? = nil,
                    processConfig: ProcessConfig? = nil,
                    setupIntent: String? = nil
                ) {
                    self.generatedCard = generatedCard
                    self.processConfig = processConfig
                    self._setupIntent = Expandable(id: setupIntent)
                }

                /// Represents a per-setup override of a reader configuration.
                public struct ProcessConfig: Codable, Hashable, Sendable {
                    /// Enable customer-initiated cancellation when processing this SetupIntent.
                    public var enableCustomerCancellation: Bool?

                    public init(
                        enableCustomerCancellation: Bool? = nil
                    ) {
                        self.enableCustomerCancellation = enableCustomerCancellation
                    }
                }
            }

            /// Represents a reader action to refund a payment.
            public struct RefundPayment: Codable, Hashable, Sendable {
                /// The amount being refunded.
                public var amount: Int?
                /// Charge that is being refunded.
                @Expandable<Stripe.Ref.Charge> public var charge: String?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: [String: String]?
                /// Payment intent that is being refunded.
                @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?
                /// The reason for the refund.
                public var reason: Reason?
                /// Unique identifier for the refund object.
                @Expandable<Stripe.Ref.Refund> public var refund: String?
                /// Boolean indicating whether the application fee should be refunded when refunding this charge.
                public var refundApplicationFee: Bool?
                public var refundPaymentConfig: RefundPaymentConfig?
                /// Boolean indicating whether the transfer should be reversed when refunding this charge.
                public var reverseTransfer: Bool?

                public init(
                    amount: Int? = nil,
                    charge: String? = nil,
                    metadata: [String: String]? = nil,
                    paymentIntent: String? = nil,
                    reason: Reason? = nil,
                    refund: String? = nil,
                    refundApplicationFee: Bool? = nil,
                    refundPaymentConfig: RefundPaymentConfig? = nil,
                    reverseTransfer: Bool? = nil
                ) {
                    self.amount = amount
                    self._charge = Expandable(id: charge)
                    self.metadata = metadata
                    self._paymentIntent = Expandable(id: paymentIntent)
                    self.reason = reason
                    self._refund = Expandable(id: refund)
                    self.refundApplicationFee = refundApplicationFee
                    self.refundPaymentConfig = refundPaymentConfig
                    self.reverseTransfer = reverseTransfer
                }

                /// The reason for the refund.
                public enum Reason: String, Codable, Hashable, Sendable {
                    case duplicate
                    case fraudulent
                    case requestedByCustomer = "requested_by_customer"
                }

                /// Represents a per-transaction override of a reader configuration.
                public struct RefundPaymentConfig: Codable, Hashable, Sendable {
                    /// Enable customer-initiated cancellation when refunding this payment.
                    public var enableCustomerCancellation: Bool?

                    public init(
                        enableCustomerCancellation: Bool? = nil
                    ) {
                        self.enableCustomerCancellation = enableCustomerCancellation
                    }
                }
            }

            /// Represents a reader action to set the reader display.
            public struct SetReaderDisplay: Codable, Hashable, Sendable {
                /// Cart object to be displayed by the reader, including line items, amounts, and currency.
                public var cart: Cart?
                /// Type of information to be displayed by the reader.
                public var `type`: String?

                public init(
                    cart: Cart? = nil,
                    `type`: String? = nil
                ) {
                    self.cart = cart
                    self.`type` = `type`
                }

                /// Represents a cart to be displayed on the reader.
                public struct Cart: Codable, Hashable, Sendable {
                    /// Three-letter ISO currency code, in lowercase.
                    public var currency: Stripe.Currency?
                    /// List of line items in the cart.
                    public var lineItems: [LineItems]?
                    /// Tax amount for the entire cart.
                    public var tax: Int?
                    /// Total amount for the entire cart, including tax.
                    public var total: Int?

                    public init(
                        currency: Stripe.Currency? = nil,
                        lineItems: [LineItems]? = nil,
                        tax: Int? = nil,
                        total: Int? = nil
                    ) {
                        self.currency = currency
                        self.lineItems = lineItems
                        self.tax = tax
                        self.total = total
                    }

                    /// Represents a line item to be displayed on the reader.
                    public struct LineItems: Codable, Hashable, Sendable {
                        /// The amount of the line item.
                        public var amount: Int?
                        /// Description of the line item.
                        public var description: String?
                        /// The quantity of the line item.
                        public var quantity: Int?

                        public init(
                            amount: Int? = nil,
                            description: String? = nil,
                            quantity: Int? = nil
                        ) {
                            self.amount = amount
                            self.description = description
                            self.quantity = quantity
                        }
                    }
                }
            }

            /// The payload `type` selects; `unknown` carries a type this package does not model.
            public indirect enum Details: Hashable, Sendable {
                case collectInputs(CollectInputs)
                case collectPaymentMethod(CollectPaymentMethod)
                case confirmPaymentIntent(ConfirmPaymentIntent)
                case printContent(PrintContent)
                case processPaymentIntent(ProcessPaymentIntent)
                case processSetupIntent(ProcessSetupIntent)
                case refundPayment(RefundPayment)
                case setReaderDisplay(SetReaderDisplay)
                case unknown(type: String)

                public var collectInputs: CollectInputs? {
                    if case .collectInputs(let value) = self { return value }
                    return nil
                }
                public var collectPaymentMethod: CollectPaymentMethod? {
                    if case .collectPaymentMethod(let value) = self { return value }
                    return nil
                }
                public var confirmPaymentIntent: ConfirmPaymentIntent? {
                    if case .confirmPaymentIntent(let value) = self { return value }
                    return nil
                }
                public var printContent: PrintContent? {
                    if case .printContent(let value) = self { return value }
                    return nil
                }
                public var processPaymentIntent: ProcessPaymentIntent? {
                    if case .processPaymentIntent(let value) = self { return value }
                    return nil
                }
                public var processSetupIntent: ProcessSetupIntent? {
                    if case .processSetupIntent(let value) = self { return value }
                    return nil
                }
                public var refundPayment: RefundPayment? {
                    if case .refundPayment(let value) = self { return value }
                    return nil
                }
                public var setReaderDisplay: SetReaderDisplay? {
                    if case .setReaderDisplay(let value) = self { return value }
                    return nil
                }

                fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                    switch type {
                    case "collect_inputs":
                        if let value = try container.decodeIfPresent(CollectInputs.self, forKey: .collectInputs) {
                            self = .collectInputs(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "collect_payment_method":
                        if let value = try container.decodeIfPresent(CollectPaymentMethod.self, forKey: .collectPaymentMethod) {
                            self = .collectPaymentMethod(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "confirm_payment_intent":
                        if let value = try container.decodeIfPresent(ConfirmPaymentIntent.self, forKey: .confirmPaymentIntent) {
                            self = .confirmPaymentIntent(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "print_content":
                        if let value = try container.decodeIfPresent(PrintContent.self, forKey: .printContent) {
                            self = .printContent(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "process_payment_intent":
                        if let value = try container.decodeIfPresent(ProcessPaymentIntent.self, forKey: .processPaymentIntent) {
                            self = .processPaymentIntent(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "process_setup_intent":
                        if let value = try container.decodeIfPresent(ProcessSetupIntent.self, forKey: .processSetupIntent) {
                            self = .processSetupIntent(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "refund_payment":
                        if let value = try container.decodeIfPresent(RefundPayment.self, forKey: .refundPayment) {
                            self = .refundPayment(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "set_reader_display":
                        if let value = try container.decodeIfPresent(SetReaderDisplay.self, forKey: .setReaderDisplay) {
                            self = .setReaderDisplay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    default: self = .unknown(type: type)
                    }
                }

                fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                    switch self {
                    case .collectInputs(let value): try container.encode(value, forKey: .collectInputs)
                    case .collectPaymentMethod(let value): try container.encode(value, forKey: .collectPaymentMethod)
                    case .confirmPaymentIntent(let value): try container.encode(value, forKey: .confirmPaymentIntent)
                    case .printContent(let value): try container.encode(value, forKey: .printContent)
                    case .processPaymentIntent(let value): try container.encode(value, forKey: .processPaymentIntent)
                    case .processSetupIntent(let value): try container.encode(value, forKey: .processSetupIntent)
                    case .refundPayment(let value): try container.encode(value, forKey: .refundPayment)
                    case .setReaderDisplay(let value): try container.encode(value, forKey: .setReaderDisplay)
                    default: break
                    }
                }
            }
        }
    }
}

extension Stripe.Ref.TerminalReader: Stripe.ResourceReference {
    public typealias Model = Stripe.Terminal.Readers.Reader
}
