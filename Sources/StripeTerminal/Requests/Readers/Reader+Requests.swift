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
import StripeModels

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Terminal.Readers.Reader {
    public enum CancelAction {}
    public enum CollectInputs {}
    public enum CollectPaymentMethod {}
    public enum ConfirmPaymentIntent {}
    public enum Create {}
    public enum Delete {}
    public enum List {}
    public enum PresentPaymentMethod {}
    public enum ProcessPaymentIntent {}
    public enum ProcessSetupIntent {}
    public enum RefundPayment {}
    public enum Retrieve {}
    public enum SetReaderDisplay {}
    public enum SucceedInputCollection {}
    public enum TimeoutInputCollection {}
    public enum Update {}
}

// POST /v1/terminal/readers/{reader}/cancel_action
extension Stripe.Terminal.Readers.Reader.CancelAction {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers/{reader}/collect_inputs
extension Stripe.Terminal.Readers.Reader.CollectInputs {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// List of inputs to be collected from the customer using the Reader.
        public var inputs: [Inputs]
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?

        public init(
            expand: [String]? = nil,
            inputs: [Inputs],
            metadata: [String: String]? = nil
        ) {
            self.expand = expand
            self.inputs = inputs
            self.metadata = metadata
        }

        public struct Inputs: Codable, Hashable, Sendable {
            /// Customize the text which will be displayed while collecting this input.
            public var customText: CustomText
            /// Indicate that this input is required, disabling the skip button.
            public var required: Bool?
            /// Options for the `selection` input.
            public var selection: Selection?
            /// List of toggles to be displayed and customization for the toggles.
            public var toggles: [Toggles]?
            /// The type of input to collect.
            public var `type`: Type

            public init(
                customText: CustomText,
                required: Bool? = nil,
                selection: Selection? = nil,
                toggles: [Toggles]? = nil,
                `type`: Type
            ) {
                self.customText = customText
                self.required = required
                self.selection = selection
                self.toggles = toggles
                self.`type` = `type`
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case email
                case numeric
                case phone
                case selection
                case signature
                case text
            }

            /// Customize the text which will be displayed while collecting this input.
            public struct CustomText: Codable, Hashable, Sendable {
                /// The description which will be displayed when collecting this input.
                public var description: String?
                /// Custom text for the skip button.
                public var skipButton: String?
                /// Custom text for the submit button.
                public var submitButton: String?
                /// The title which will be displayed when collecting this input.
                public var title: String

                public init(
                    description: String? = nil,
                    skipButton: String? = nil,
                    submitButton: String? = nil,
                    title: String
                ) {
                    self.description = description
                    self.skipButton = skipButton
                    self.submitButton = submitButton
                    self.title = title
                }
            }

            /// Options for the `selection` input.
            public struct Selection: Codable, Hashable, Sendable {
                /// List of choices for the `selection` input.
                public var choices: [Choices]

                public init(
                    choices: [Choices]
                ) {
                    self.choices = choices
                }

                public struct Choices: Codable, Hashable, Sendable {
                    /// The unique identifier for this choice.
                    public var id: String
                    /// The style of the button which will be shown for this choice.
                    public var style: Style?
                    /// The text which will be shown on the button for this choice.
                    public var text: String

                    public init(
                        id: String,
                        style: Style? = nil,
                        text: String
                    ) {
                        self.id = id
                        self.style = style
                        self.text = text
                    }

                    public enum Style: String, Codable, Hashable, Sendable {
                        case primary
                        case secondary
                    }
                }
            }

            public struct Toggles: Codable, Hashable, Sendable {
                /// The default value of the toggle.
                public var defaultValue: DefaultValue?
                /// The description which will be displayed for the toggle.
                public var description: String?
                /// The title which will be displayed for the toggle.
                public var title: String?

                public init(
                    defaultValue: DefaultValue? = nil,
                    description: String? = nil,
                    title: String? = nil
                ) {
                    self.defaultValue = defaultValue
                    self.description = description
                    self.title = title
                }

                public enum DefaultValue: String, Codable, Hashable, Sendable {
                    case disabled
                    case enabled
                }
            }
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers/{reader}/collect_payment_method
extension Stripe.Terminal.Readers.Reader.CollectPaymentMethod {
    public struct Request: Codable, Hashable, Sendable {
        /// Configuration overrides for this collection, such as tipping, surcharging, and customer cancellation settings.
        public var collectConfig: CollectConfig?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The ID of the PaymentIntent to collect a payment method for.
        public var paymentIntent: String

        public init(
            collectConfig: CollectConfig? = nil,
            expand: [String]? = nil,
            paymentIntent: String
        ) {
            self.collectConfig = collectConfig
            self.expand = expand
            self.paymentIntent = paymentIntent
        }

        /// Configuration overrides for this collection, such as tipping, surcharging, and customer cancellation settings.
        public struct CollectConfig: Codable, Hashable, Sendable {
            /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
            public var allowRedisplay: AllowRedisplay?
            /// Enables cancel button on transaction screens.
            public var enableCustomerCancellation: Bool?
            /// Override showing a tipping selection screen on this transaction.
            public var skipTipping: Bool?
            /// Tipping configuration for this transaction.
            public var tipping: Tipping?

            public init(
                allowRedisplay: AllowRedisplay? = nil,
                enableCustomerCancellation: Bool? = nil,
                skipTipping: Bool? = nil,
                tipping: Tipping? = nil
            ) {
                self.allowRedisplay = allowRedisplay
                self.enableCustomerCancellation = enableCustomerCancellation
                self.skipTipping = skipTipping
                self.tipping = tipping
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

            /// Tipping configuration for this transaction.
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

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers/{reader}/confirm_payment_intent
extension Stripe.Terminal.Readers.Reader.ConfirmPaymentIntent {
    public struct Request: Codable, Hashable, Sendable {
        /// Configuration overrides for this confirmation, such as surcharge settings and return URL.
        public var confirmConfig: ConfirmConfig?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The ID of the PaymentIntent to confirm.
        public var paymentIntent: String

        public init(
            confirmConfig: ConfirmConfig? = nil,
            expand: [String]? = nil,
            paymentIntent: String
        ) {
            self.confirmConfig = confirmConfig
            self.expand = expand
            self.paymentIntent = paymentIntent
        }

        /// Configuration overrides for this confirmation, such as surcharge settings and return URL.
        public struct ConfirmConfig: Codable, Hashable, Sendable {
            /// The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app.
            public var returnUrl: String?

            public init(
                returnUrl: String? = nil
            ) {
                self.returnUrl = returnUrl
            }
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers
extension Stripe.Terminal.Readers.Reader.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Custom label given to the reader for easier identification.
        public var label: String?
        /// The location to assign the reader to.
        public var location: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// A code generated by the reader used for registering to an account.
        public var registrationCode: String

        public init(
            expand: [String]? = nil,
            label: String? = nil,
            location: String? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            registrationCode: String
        ) {
            self.expand = expand
            self.label = label
            self.location = location
            self.metadata = metadata
            self.registrationCode = registrationCode
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// DELETE /v1/terminal/readers/{reader}
extension Stripe.Terminal.Readers.Reader.Delete {
    public typealias Response = DeletedObject<Stripe.Terminal.Readers.Reader>
}

// GET /v1/terminal/readers
extension Stripe.Terminal.Readers.Reader.List {
    public struct Request: Codable, Hashable, Sendable {
        /// Filters readers by device type.
        public var deviceType: DeviceType?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A location ID to filter the response list to only readers at the specific location.
        public var location: String?
        /// Filters readers by serial number.
        public var serialNumber: String?
        /// A cursor for use in pagination.
        public var startingAfter: String?
        /// A status filter to filter readers to only offline or online readers.
        public var status: Status?

        public init(
            deviceType: DeviceType? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            location: String? = nil,
            serialNumber: String? = nil,
            startingAfter: String? = nil,
            status: Status? = nil
        ) {
            self.deviceType = deviceType
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.location = location
            self.serialNumber = serialNumber
            self.startingAfter = startingAfter
            self.status = status
        }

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

        public enum Status: String, Codable, Hashable, Sendable {
            case offline
            case online
        }
    }

    public typealias Response = Stripe.Page<Stripe.Terminal.Readers.Reader>
}

// POST /v1/test_helpers/terminal/readers/{reader}/present_payment_method
extension Stripe.Terminal.Readers.Reader.PresentPaymentMethod {
    public struct Request: Codable, Hashable, Sendable {
        /// Simulated on-reader tip amount.
        public var amountTip: Int?
        /// Simulated data for the card payment method.
        public var card: Card?
        /// Simulated data for the card_present payment method.
        public var cardPresent: CardPresent?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Simulated data for the interac_present payment method.
        public var interacPresent: InteracPresent?
        /// Simulated payment type.
        public var `type`: Type?

        public init(
            amountTip: Int? = nil,
            card: Card? = nil,
            cardPresent: CardPresent? = nil,
            expand: [String]? = nil,
            interacPresent: InteracPresent? = nil,
            `type`: Type? = nil
        ) {
            self.amountTip = amountTip
            self.card = card
            self.cardPresent = cardPresent
            self.expand = expand
            self.interacPresent = interacPresent
            self.`type` = `type`
        }

        public enum `Type`: String, Codable, Hashable, Sendable {
            case card
            case cardPresent = "card_present"
            case interacPresent = "interac_present"
        }

        /// Simulated data for the card payment method.
        public struct Card: Codable, Hashable, Sendable {
            /// Card security code.
            public var cvc: String?
            /// Two-digit number representing the card's expiration month.
            public var expMonth: Int
            /// Two- or four-digit number representing the card's expiration year.
            public var expYear: Int
            /// The card number, as a string without any separators.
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

        /// Simulated data for the card_present payment method.
        public struct CardPresent: Codable, Hashable, Sendable {
            /// The card number, as a string without any separators.
            public var number: String?

            public init(
                number: String? = nil
            ) {
                self.number = number
            }
        }

        /// Simulated data for the interac_present payment method.
        public struct InteracPresent: Codable, Hashable, Sendable {
            /// The Interac card number.
            public var number: String?

            public init(
                number: String? = nil
            ) {
                self.number = number
            }
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers/{reader}/process_payment_intent
extension Stripe.Terminal.Readers.Reader.ProcessPaymentIntent {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The ID of the PaymentIntent to process on the reader.
        public var paymentIntent: String
        /// Configuration overrides for this transaction, such as tipping and customer cancellation settings.
        public var processConfig: ProcessConfig?

        public init(
            expand: [String]? = nil,
            paymentIntent: String,
            processConfig: ProcessConfig? = nil
        ) {
            self.expand = expand
            self.paymentIntent = paymentIntent
            self.processConfig = processConfig
        }

        /// Configuration overrides for this transaction, such as tipping and customer cancellation settings.
        public struct ProcessConfig: Codable, Hashable, Sendable {
            /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
            public var allowRedisplay: AllowRedisplay?
            /// Enables cancel button on transaction screens.
            public var enableCustomerCancellation: Bool?
            /// The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app.
            public var returnUrl: String?
            /// Override showing a tipping selection screen on this transaction.
            public var skipTipping: Bool?
            /// Tipping configuration for this transaction.
            public var tipping: Tipping?

            public init(
                allowRedisplay: AllowRedisplay? = nil,
                enableCustomerCancellation: Bool? = nil,
                returnUrl: String? = nil,
                skipTipping: Bool? = nil,
                tipping: Tipping? = nil
            ) {
                self.allowRedisplay = allowRedisplay
                self.enableCustomerCancellation = enableCustomerCancellation
                self.returnUrl = returnUrl
                self.skipTipping = skipTipping
                self.tipping = tipping
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

            /// Tipping configuration for this transaction.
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

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers/{reader}/process_setup_intent
extension Stripe.Terminal.Readers.Reader.ProcessSetupIntent {
    public struct Request: Codable, Hashable, Sendable {
        /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
        public var allowRedisplay: AllowRedisplay
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Configuration overrides for this setup, such as MOTO and customer cancellation settings.
        public var processConfig: ProcessConfig?
        /// The ID of the SetupIntent to process on the reader.
        public var setupIntent: String

        public init(
            allowRedisplay: AllowRedisplay,
            expand: [String]? = nil,
            processConfig: ProcessConfig? = nil,
            setupIntent: String
        ) {
            self.allowRedisplay = allowRedisplay
            self.expand = expand
            self.processConfig = processConfig
            self.setupIntent = setupIntent
        }

        public enum AllowRedisplay: String, Codable, Hashable, Sendable {
            case always
            case limited
            case unspecified
        }

        /// Configuration overrides for this setup, such as MOTO and customer cancellation settings.
        public struct ProcessConfig: Codable, Hashable, Sendable {
            /// Enables cancel button on transaction screens.
            public var enableCustomerCancellation: Bool?

            public init(
                enableCustomerCancellation: Bool? = nil
            ) {
                self.enableCustomerCancellation = enableCustomerCancellation
            }
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers/{reader}/refund_payment
extension Stripe.Terminal.Readers.Reader.RefundPayment {
    public struct Request: Codable, Hashable, Sendable {
        /// A positive integer in __cents__ representing how much of this charge to refund.
        public var amount: Int?
        /// ID of the Charge to refund.
        public var charge: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// ID of the PaymentIntent to refund.
        public var paymentIntent: String?
        /// Boolean indicating whether the application fee should be refunded when refunding this charge.
        public var refundApplicationFee: Bool?
        /// Configuration overrides for this refund, such as customer cancellation settings.
        public var refundPaymentConfig: RefundPaymentConfig?
        /// Boolean indicating whether the transfer should be reversed when refunding this charge.
        public var reverseTransfer: Bool?

        public init(
            amount: Int? = nil,
            charge: String? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            paymentIntent: String? = nil,
            refundApplicationFee: Bool? = nil,
            refundPaymentConfig: RefundPaymentConfig? = nil,
            reverseTransfer: Bool? = nil
        ) {
            self.amount = amount
            self.charge = charge
            self.expand = expand
            self.metadata = metadata
            self.paymentIntent = paymentIntent
            self.refundApplicationFee = refundApplicationFee
            self.refundPaymentConfig = refundPaymentConfig
            self.reverseTransfer = reverseTransfer
        }

        /// Configuration overrides for this refund, such as customer cancellation settings.
        public struct RefundPaymentConfig: Codable, Hashable, Sendable {
            /// Enables cancel button on transaction screens.
            public var enableCustomerCancellation: Bool?

            public init(
                enableCustomerCancellation: Bool? = nil
            ) {
                self.enableCustomerCancellation = enableCustomerCancellation
            }
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// GET /v1/terminal/readers/{reader}
extension Stripe.Terminal.Readers.Reader.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers/{reader}/set_reader_display
extension Stripe.Terminal.Readers.Reader.SetReaderDisplay {
    public struct Request: Codable, Hashable, Sendable {
        /// Cart details to display on the reader screen, including line items, amounts, and currency.
        public var cart: Cart?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Type of information to display.
        public var `type`: String

        public init(
            cart: Cart? = nil,
            expand: [String]? = nil,
            `type`: String
        ) {
            self.cart = cart
            self.expand = expand
            self.`type` = `type`
        }

        /// Cart details to display on the reader screen, including line items, amounts, and currency.
        public struct Cart: Codable, Hashable, Sendable {
            /// Three-letter ISO currency code, in lowercase.
            public var currency: Stripe.Currency
            /// Array of line items to display.
            public var lineItems: [LineItems]
            /// The amount of tax in the smallest currency unit.
            public var tax: Int?
            /// Total balance of cart due in the smallest currency unit.
            public var total: Int

            public init(
                currency: Stripe.Currency,
                lineItems: [LineItems],
                tax: Int? = nil,
                total: Int
            ) {
                self.currency = currency
                self.lineItems = lineItems
                self.tax = tax
                self.total = total
            }

            public struct LineItems: Codable, Hashable, Sendable {
                /// The price of the item in the smallest currency unit.
                public var amount: Int
                /// The description or name of the item.
                public var description: String
                /// The quantity of the line item being purchased.
                public var quantity: Int

                public init(
                    amount: Int,
                    description: String,
                    quantity: Int
                ) {
                    self.amount = amount
                    self.description = description
                    self.quantity = quantity
                }
            }
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/test_helpers/terminal/readers/{reader}/succeed_input_collection
extension Stripe.Terminal.Readers.Reader.SucceedInputCollection {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// This parameter defines the skip behavior for input collection.
        public var skipNonRequiredInputs: SkipNonRequiredInputs?

        public init(
            expand: [String]? = nil,
            skipNonRequiredInputs: SkipNonRequiredInputs? = nil
        ) {
            self.expand = expand
            self.skipNonRequiredInputs = skipNonRequiredInputs
        }

        public enum SkipNonRequiredInputs: String, Codable, Hashable, Sendable {
            case all
            case none
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/test_helpers/terminal/readers/{reader}/timeout_input_collection
extension Stripe.Terminal.Readers.Reader.TimeoutInputCollection {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            expand: [String]? = nil
        ) {
            self.expand = expand
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}

// POST /v1/terminal/readers/{reader}
extension Stripe.Terminal.Readers.Reader.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// The new label of the reader.
        public var label: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?

        public init(
            expand: [String]? = nil,
            label: String? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil
        ) {
            self.expand = expand
            self.label = label
            self.metadata = metadata
        }
    }

    public typealias Response = Stripe.Terminal.Readers.Reader
}
