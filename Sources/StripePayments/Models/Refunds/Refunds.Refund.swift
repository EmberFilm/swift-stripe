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

extension Stripe.Refunds {
    /// Refund objects allow you to refund a previously created charge that isn't refunded yet.
    public struct Refund: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Amount, in cents (or local equivalent).
        public var amount: Int?
        /// ID of the Connect application that created the refund.
        @Expandable<Stripe.Ref.Application> public var application: String?
        /// Balance transaction that describes the impact on your account balance.
        @Expandable<Stripe.Ref.BalanceTransaction> public var balanceTransaction: String?
        /// ID of the charge that's refunded.
        @Expandable<Stripe.Ref.Charge> public var charge: String?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// ID of the customer of this refund.
        @Expandable<Stripe.Ref.Customer> public var customer: String?
        /// ID of the account of this refund.
        public var customerAccount: String?
        /// An arbitrary string attached to the object.
        public var description: String?
        public var destinationDetails: DestinationDetails?
        /// After the refund fails, this balance transaction describes the adjustment made on your account balance that reverses.
        @Expandable<Stripe.Ref.BalanceTransaction> public var failureBalanceTransaction: String?
        /// Provides the reason for the refund failure.
        public var failureReason: String?
        /// For payment methods without native refund support (for example, Konbini, PromptPay), provide an email address for the.
        public var instructionsEmail: String?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        public var nextAction: NextAction?
        /// ID of the PaymentIntent that's refunded.
        @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?
        /// ID of the payment method associated with this refund.
        @Expandable<Stripe.Ref.PaymentMethod> public var paymentMethod: String?
        /// Provides the reason for why the refund is pending.
        public var pendingReason: PendingReason?
        public var presentmentDetails: Stripe.Shared.PresentmentDetails?
        /// Reason for the refund, which is either user-provided (`duplicate`, `fraudulent`, or `requested_by_customer`) or.
        public var reason: Reason?
        /// This is the transaction number that appears on email receipts sent for this refund.
        public var receiptNumber: String?
        /// The transfer reversal that's associated with the refund.
        @Expandable<Stripe.Ref.TransferReversal> public var sourceTransferReversal: String?
        /// Status of the refund.
        public var status: String?
        /// This refers to the transfer reversal object if the accompanying transfer reverses.
        @Expandable<Stripe.Ref.TransferReversal> public var transferReversal: String?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            application: String? = nil,
            balanceTransaction: String? = nil,
            charge: String? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            destinationDetails: DestinationDetails? = nil,
            failureBalanceTransaction: String? = nil,
            failureReason: String? = nil,
            instructionsEmail: String? = nil,
            metadata: [String: String]? = nil,
            nextAction: NextAction? = nil,
            paymentIntent: String? = nil,
            paymentMethod: String? = nil,
            pendingReason: PendingReason? = nil,
            presentmentDetails: Stripe.Shared.PresentmentDetails? = nil,
            reason: Reason? = nil,
            receiptNumber: String? = nil,
            sourceTransferReversal: String? = nil,
            status: String? = nil,
            transferReversal: String? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self._application = Expandable(id: application)
            self._balanceTransaction = Expandable(id: balanceTransaction)
            self._charge = Expandable(id: charge)
            self.created = created
            self.currency = currency
            self._customer = Expandable(id: customer)
            self.customerAccount = customerAccount
            self.description = description
            self.destinationDetails = destinationDetails
            self._failureBalanceTransaction = Expandable(id: failureBalanceTransaction)
            self.failureReason = failureReason
            self.instructionsEmail = instructionsEmail
            self.metadata = metadata
            self.nextAction = nextAction
            self._paymentIntent = Expandable(id: paymentIntent)
            self._paymentMethod = Expandable(id: paymentMethod)
            self.pendingReason = pendingReason
            self.presentmentDetails = presentmentDetails
            self.reason = reason
            self.receiptNumber = receiptNumber
            self._sourceTransferReversal = Expandable(id: sourceTransferReversal)
            self.status = status
            self._transferReversal = Expandable(id: transferReversal)
        }

        /// Provides the reason for why the refund is pending.
        public enum PendingReason: String, Codable, Hashable, Sendable {
            case chargePending = "charge_pending"
            case insufficientFunds = "insufficient_funds"
            case processing
        }

        /// Reason for the refund, which is either user-provided (`duplicate`, `fraudulent`, or `requested_by_customer`) or.
        public enum Reason: String, Codable, Hashable, Sendable {
            case duplicate
            case expiredUncapturedCharge = "expired_uncaptured_charge"
            case fraudulent
            case requestedByCustomer = "requested_by_customer"
        }

        public struct DestinationDetails: Codable, Hashable, Sendable {
            /// The type of transaction-specific details of the payment method used in the refund (e.g., `card`).
            public var `type`: String?
            /// The payload `type` selects.
            public var details: Details

            fileprivate enum CodingKeys: String, CodingKey {
                case `type`
                case affirm
                case afterpayClearpay
                case alipay
                case alma
                case amazonPay
                case auBankTransfer
                case bizum
                case blik
                case brBankTransfer
                case card
                case cashapp
                case crypto
                case customerCashBalance
                case eps
                case euBankTransfer
                case gbBankTransfer
                case giropay
                case grabpay
                case jpBankTransfer
                case klarna
                case mbWay
                case multibanco
                case mxBankTransfer
                case nzBankTransfer
                case p24
                case paynow
                case paypal
                case pix
                case revolut
                case scalapay
                case sofort
                case swish
                case thBankTransfer
                case twint
                case upi
                case usBankTransfer
                case wechatPay
                case zip
            }

            public init(
                `type`: String? = nil,
                details: Details
            ) {
                self.`type` = `type`
                self.details = details
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.`type` = try container.decodeIfPresent(String.self, forKey: .`type`)
                self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encodeIfPresent(`type`, forKey: .`type`)
                try details.encode(into: &container)
            }

            public struct Affirm: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Alipay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Alma: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct AuBankTransfer: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Bizum: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Blik: Codable, Hashable, Sendable {
                /// For refunds declined by the network, a decline code provided by the network which indicates the reason the refund.
                public var networkDeclineCode: String?
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    networkDeclineCode: String? = nil,
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.networkDeclineCode = networkDeclineCode
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct BrBankTransfer: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Card: Codable, Hashable, Sendable {
                /// Value of the reference number assigned to the refund.
                public var reference: String?
                /// Status of the reference number on the refund.
                public var referenceStatus: String?
                /// Type of the reference number assigned to the refund.
                public var referenceType: String?
                /// The type of refund.
                public var `type`: Type?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil,
                    referenceType: String? = nil,
                    `type`: Type? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                    self.referenceType = referenceType
                    self.`type` = `type`
                }

                /// The type of refund.
                public enum `Type`: String, Codable, Hashable, Sendable {
                    case pending
                    case refund
                    case reversal
                }
            }

            public struct Cashapp: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Crypto: Codable, Hashable, Sendable {
                /// The transaction hash of the refund.
                public var reference: String?

                public init(
                    reference: String? = nil
                ) {
                    self.reference = reference
                }
            }

            public struct CustomerCashBalance: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Eps: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct EuBankTransfer: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct GbBankTransfer: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Giropay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Grabpay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct JpBankTransfer: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Klarna: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct MbWay: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Multibanco: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct MxBankTransfer: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct NzBankTransfer: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct P24: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Paynow: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Paypal: Codable, Hashable, Sendable {
                /// For refunds declined by the network, a decline code provided by the network which indicates the reason the refund.
                public var networkDeclineCode: String?
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    networkDeclineCode: String? = nil,
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.networkDeclineCode = networkDeclineCode
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Pix: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Revolut: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Scalapay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Sofort: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Swish: Codable, Hashable, Sendable {
                /// For refunds declined by the network, a decline code provided by the network which indicates the reason the refund.
                public var networkDeclineCode: String?
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    networkDeclineCode: String? = nil,
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.networkDeclineCode = networkDeclineCode
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct ThBankTransfer: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct Twint: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Upi: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct UsBankTransfer: Codable, Hashable, Sendable {
                /// The reference assigned to the refund.
                public var reference: String?
                /// Status of the reference on the refund.
                public var referenceStatus: String?

                public init(
                    reference: String? = nil,
                    referenceStatus: String? = nil
                ) {
                    self.reference = reference
                    self.referenceStatus = referenceStatus
                }
            }

            public struct WechatPay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Zip: Codable, Hashable, Sendable {
                public init() {}
            }

            /// The payload `type` selects; `unknown` carries a type this package does not model.
            public indirect enum Details: Hashable, Sendable {
                case affirm(Affirm)
                case afterpayClearpay(AfterpayClearpay)
                case alipay(Alipay)
                case alma(Alma)
                case amazonPay(AmazonPay)
                case auBankTransfer(AuBankTransfer)
                case bizum(Bizum)
                case blik(Blik)
                case brBankTransfer(BrBankTransfer)
                case card(Card)
                case cashapp(Cashapp)
                case crypto(Crypto)
                case customerCashBalance(CustomerCashBalance)
                case eps(Eps)
                case euBankTransfer(EuBankTransfer)
                case gbBankTransfer(GbBankTransfer)
                case giropay(Giropay)
                case grabpay(Grabpay)
                case jpBankTransfer(JpBankTransfer)
                case klarna(Klarna)
                case mbWay(MbWay)
                case multibanco(Multibanco)
                case mxBankTransfer(MxBankTransfer)
                case nzBankTransfer(NzBankTransfer)
                case p24(P24)
                case paynow(Paynow)
                case paypal(Paypal)
                case pix(Pix)
                case revolut(Revolut)
                case scalapay(Scalapay)
                case sofort(Sofort)
                case swish(Swish)
                case thBankTransfer(ThBankTransfer)
                case twint(Twint)
                case upi(Upi)
                case usBankTransfer(UsBankTransfer)
                case wechatPay(WechatPay)
                case zip(Zip)
                case unknown(type: String)

                public var affirm: Affirm? {
                    if case .affirm(let value) = self { return value }
                    return nil
                }
                public var afterpayClearpay: AfterpayClearpay? {
                    if case .afterpayClearpay(let value) = self { return value }
                    return nil
                }
                public var alipay: Alipay? {
                    if case .alipay(let value) = self { return value }
                    return nil
                }
                public var alma: Alma? {
                    if case .alma(let value) = self { return value }
                    return nil
                }
                public var amazonPay: AmazonPay? {
                    if case .amazonPay(let value) = self { return value }
                    return nil
                }
                public var auBankTransfer: AuBankTransfer? {
                    if case .auBankTransfer(let value) = self { return value }
                    return nil
                }
                public var bizum: Bizum? {
                    if case .bizum(let value) = self { return value }
                    return nil
                }
                public var blik: Blik? {
                    if case .blik(let value) = self { return value }
                    return nil
                }
                public var brBankTransfer: BrBankTransfer? {
                    if case .brBankTransfer(let value) = self { return value }
                    return nil
                }
                public var card: Card? {
                    if case .card(let value) = self { return value }
                    return nil
                }
                public var cashapp: Cashapp? {
                    if case .cashapp(let value) = self { return value }
                    return nil
                }
                public var crypto: Crypto? {
                    if case .crypto(let value) = self { return value }
                    return nil
                }
                public var customerCashBalance: CustomerCashBalance? {
                    if case .customerCashBalance(let value) = self { return value }
                    return nil
                }
                public var eps: Eps? {
                    if case .eps(let value) = self { return value }
                    return nil
                }
                public var euBankTransfer: EuBankTransfer? {
                    if case .euBankTransfer(let value) = self { return value }
                    return nil
                }
                public var gbBankTransfer: GbBankTransfer? {
                    if case .gbBankTransfer(let value) = self { return value }
                    return nil
                }
                public var giropay: Giropay? {
                    if case .giropay(let value) = self { return value }
                    return nil
                }
                public var grabpay: Grabpay? {
                    if case .grabpay(let value) = self { return value }
                    return nil
                }
                public var jpBankTransfer: JpBankTransfer? {
                    if case .jpBankTransfer(let value) = self { return value }
                    return nil
                }
                public var klarna: Klarna? {
                    if case .klarna(let value) = self { return value }
                    return nil
                }
                public var mbWay: MbWay? {
                    if case .mbWay(let value) = self { return value }
                    return nil
                }
                public var multibanco: Multibanco? {
                    if case .multibanco(let value) = self { return value }
                    return nil
                }
                public var mxBankTransfer: MxBankTransfer? {
                    if case .mxBankTransfer(let value) = self { return value }
                    return nil
                }
                public var nzBankTransfer: NzBankTransfer? {
                    if case .nzBankTransfer(let value) = self { return value }
                    return nil
                }
                public var p24: P24? {
                    if case .p24(let value) = self { return value }
                    return nil
                }
                public var paynow: Paynow? {
                    if case .paynow(let value) = self { return value }
                    return nil
                }
                public var paypal: Paypal? {
                    if case .paypal(let value) = self { return value }
                    return nil
                }
                public var pix: Pix? {
                    if case .pix(let value) = self { return value }
                    return nil
                }
                public var revolut: Revolut? {
                    if case .revolut(let value) = self { return value }
                    return nil
                }
                public var scalapay: Scalapay? {
                    if case .scalapay(let value) = self { return value }
                    return nil
                }
                public var sofort: Sofort? {
                    if case .sofort(let value) = self { return value }
                    return nil
                }
                public var swish: Swish? {
                    if case .swish(let value) = self { return value }
                    return nil
                }
                public var thBankTransfer: ThBankTransfer? {
                    if case .thBankTransfer(let value) = self { return value }
                    return nil
                }
                public var twint: Twint? {
                    if case .twint(let value) = self { return value }
                    return nil
                }
                public var upi: Upi? {
                    if case .upi(let value) = self { return value }
                    return nil
                }
                public var usBankTransfer: UsBankTransfer? {
                    if case .usBankTransfer(let value) = self { return value }
                    return nil
                }
                public var wechatPay: WechatPay? {
                    if case .wechatPay(let value) = self { return value }
                    return nil
                }
                public var zip: Zip? {
                    if case .zip(let value) = self { return value }
                    return nil
                }

                fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                    switch type {
                    case "affirm":
                        if let value = try container.decodeIfPresent(Affirm.self, forKey: .affirm) {
                            self = .affirm(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "afterpay_clearpay":
                        if let value = try container.decodeIfPresent(AfterpayClearpay.self, forKey: .afterpayClearpay) {
                            self = .afterpayClearpay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "alipay":
                        if let value = try container.decodeIfPresent(Alipay.self, forKey: .alipay) {
                            self = .alipay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "alma":
                        if let value = try container.decodeIfPresent(Alma.self, forKey: .alma) {
                            self = .alma(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "amazon_pay":
                        if let value = try container.decodeIfPresent(AmazonPay.self, forKey: .amazonPay) {
                            self = .amazonPay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "au_bank_transfer":
                        if let value = try container.decodeIfPresent(AuBankTransfer.self, forKey: .auBankTransfer) {
                            self = .auBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "bizum":
                        if let value = try container.decodeIfPresent(Bizum.self, forKey: .bizum) {
                            self = .bizum(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "blik":
                        if let value = try container.decodeIfPresent(Blik.self, forKey: .blik) {
                            self = .blik(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "br_bank_transfer":
                        if let value = try container.decodeIfPresent(BrBankTransfer.self, forKey: .brBankTransfer) {
                            self = .brBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "card":
                        if let value = try container.decodeIfPresent(Card.self, forKey: .card) {
                            self = .card(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "cashapp":
                        if let value = try container.decodeIfPresent(Cashapp.self, forKey: .cashapp) {
                            self = .cashapp(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "crypto":
                        if let value = try container.decodeIfPresent(Crypto.self, forKey: .crypto) {
                            self = .crypto(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "customer_cash_balance":
                        if let value = try container.decodeIfPresent(CustomerCashBalance.self, forKey: .customerCashBalance) {
                            self = .customerCashBalance(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "eps":
                        if let value = try container.decodeIfPresent(Eps.self, forKey: .eps) {
                            self = .eps(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "eu_bank_transfer":
                        if let value = try container.decodeIfPresent(EuBankTransfer.self, forKey: .euBankTransfer) {
                            self = .euBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "gb_bank_transfer":
                        if let value = try container.decodeIfPresent(GbBankTransfer.self, forKey: .gbBankTransfer) {
                            self = .gbBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "giropay":
                        if let value = try container.decodeIfPresent(Giropay.self, forKey: .giropay) {
                            self = .giropay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "grabpay":
                        if let value = try container.decodeIfPresent(Grabpay.self, forKey: .grabpay) {
                            self = .grabpay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "jp_bank_transfer":
                        if let value = try container.decodeIfPresent(JpBankTransfer.self, forKey: .jpBankTransfer) {
                            self = .jpBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "klarna":
                        if let value = try container.decodeIfPresent(Klarna.self, forKey: .klarna) {
                            self = .klarna(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "mb_way":
                        if let value = try container.decodeIfPresent(MbWay.self, forKey: .mbWay) {
                            self = .mbWay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "multibanco":
                        if let value = try container.decodeIfPresent(Multibanco.self, forKey: .multibanco) {
                            self = .multibanco(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "mx_bank_transfer":
                        if let value = try container.decodeIfPresent(MxBankTransfer.self, forKey: .mxBankTransfer) {
                            self = .mxBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "nz_bank_transfer":
                        if let value = try container.decodeIfPresent(NzBankTransfer.self, forKey: .nzBankTransfer) {
                            self = .nzBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "p24":
                        if let value = try container.decodeIfPresent(P24.self, forKey: .p24) {
                            self = .p24(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "paynow":
                        if let value = try container.decodeIfPresent(Paynow.self, forKey: .paynow) {
                            self = .paynow(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "paypal":
                        if let value = try container.decodeIfPresent(Paypal.self, forKey: .paypal) {
                            self = .paypal(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "pix":
                        if let value = try container.decodeIfPresent(Pix.self, forKey: .pix) {
                            self = .pix(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "revolut":
                        if let value = try container.decodeIfPresent(Revolut.self, forKey: .revolut) {
                            self = .revolut(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "scalapay":
                        if let value = try container.decodeIfPresent(Scalapay.self, forKey: .scalapay) {
                            self = .scalapay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "sofort":
                        if let value = try container.decodeIfPresent(Sofort.self, forKey: .sofort) {
                            self = .sofort(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "swish":
                        if let value = try container.decodeIfPresent(Swish.self, forKey: .swish) {
                            self = .swish(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "th_bank_transfer":
                        if let value = try container.decodeIfPresent(ThBankTransfer.self, forKey: .thBankTransfer) {
                            self = .thBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "twint":
                        if let value = try container.decodeIfPresent(Twint.self, forKey: .twint) {
                            self = .twint(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "upi":
                        if let value = try container.decodeIfPresent(Upi.self, forKey: .upi) {
                            self = .upi(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "us_bank_transfer":
                        if let value = try container.decodeIfPresent(UsBankTransfer.self, forKey: .usBankTransfer) {
                            self = .usBankTransfer(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "wechat_pay":
                        if let value = try container.decodeIfPresent(WechatPay.self, forKey: .wechatPay) {
                            self = .wechatPay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "zip":
                        if let value = try container.decodeIfPresent(Zip.self, forKey: .zip) {
                            self = .zip(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    default: self = .unknown(type: type)
                    }
                }

                fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                    switch self {
                    case .affirm(let value): try container.encode(value, forKey: .affirm)
                    case .afterpayClearpay(let value): try container.encode(value, forKey: .afterpayClearpay)
                    case .alipay(let value): try container.encode(value, forKey: .alipay)
                    case .alma(let value): try container.encode(value, forKey: .alma)
                    case .amazonPay(let value): try container.encode(value, forKey: .amazonPay)
                    case .auBankTransfer(let value): try container.encode(value, forKey: .auBankTransfer)
                    case .bizum(let value): try container.encode(value, forKey: .bizum)
                    case .blik(let value): try container.encode(value, forKey: .blik)
                    case .brBankTransfer(let value): try container.encode(value, forKey: .brBankTransfer)
                    case .card(let value): try container.encode(value, forKey: .card)
                    case .cashapp(let value): try container.encode(value, forKey: .cashapp)
                    case .crypto(let value): try container.encode(value, forKey: .crypto)
                    case .customerCashBalance(let value): try container.encode(value, forKey: .customerCashBalance)
                    case .eps(let value): try container.encode(value, forKey: .eps)
                    case .euBankTransfer(let value): try container.encode(value, forKey: .euBankTransfer)
                    case .gbBankTransfer(let value): try container.encode(value, forKey: .gbBankTransfer)
                    case .giropay(let value): try container.encode(value, forKey: .giropay)
                    case .grabpay(let value): try container.encode(value, forKey: .grabpay)
                    case .jpBankTransfer(let value): try container.encode(value, forKey: .jpBankTransfer)
                    case .klarna(let value): try container.encode(value, forKey: .klarna)
                    case .mbWay(let value): try container.encode(value, forKey: .mbWay)
                    case .multibanco(let value): try container.encode(value, forKey: .multibanco)
                    case .mxBankTransfer(let value): try container.encode(value, forKey: .mxBankTransfer)
                    case .nzBankTransfer(let value): try container.encode(value, forKey: .nzBankTransfer)
                    case .p24(let value): try container.encode(value, forKey: .p24)
                    case .paynow(let value): try container.encode(value, forKey: .paynow)
                    case .paypal(let value): try container.encode(value, forKey: .paypal)
                    case .pix(let value): try container.encode(value, forKey: .pix)
                    case .revolut(let value): try container.encode(value, forKey: .revolut)
                    case .scalapay(let value): try container.encode(value, forKey: .scalapay)
                    case .sofort(let value): try container.encode(value, forKey: .sofort)
                    case .swish(let value): try container.encode(value, forKey: .swish)
                    case .thBankTransfer(let value): try container.encode(value, forKey: .thBankTransfer)
                    case .twint(let value): try container.encode(value, forKey: .twint)
                    case .upi(let value): try container.encode(value, forKey: .upi)
                    case .usBankTransfer(let value): try container.encode(value, forKey: .usBankTransfer)
                    case .wechatPay(let value): try container.encode(value, forKey: .wechatPay)
                    case .zip(let value): try container.encode(value, forKey: .zip)
                    default: break
                    }
                }
            }
        }

        public struct NextAction: Codable, Hashable, Sendable {
            public var displayDetails: DisplayDetails?
            /// Type of the next action to perform.
            public var `type`: String?

            public init(
                displayDetails: DisplayDetails? = nil,
                `type`: String? = nil
            ) {
                self.displayDetails = displayDetails
                self.`type` = `type`
            }

            public struct DisplayDetails: Codable, Hashable, Sendable {
                public var emailSent: EmailSent?
                /// The expiry timestamp.
                public var expiresAt: Date?

                public init(
                    emailSent: EmailSent? = nil,
                    expiresAt: Date? = nil
                ) {
                    self.emailSent = emailSent
                    self.expiresAt = expiresAt
                }

                public struct EmailSent: Codable, Hashable, Sendable {
                    /// The timestamp when the email was sent.
                    public var emailSentAt: Date?
                    /// The recipient's email address.
                    public var emailSentTo: String?

                    public init(
                        emailSentAt: Date? = nil,
                        emailSentTo: String? = nil
                    ) {
                        self.emailSentAt = emailSentAt
                        self.emailSentTo = emailSentTo
                    }
                }
            }
        }
    }
}

extension Stripe.Ref.Refund: Stripe.ResourceReference {
    public typealias Model = Stripe.Refunds.Refund
}
