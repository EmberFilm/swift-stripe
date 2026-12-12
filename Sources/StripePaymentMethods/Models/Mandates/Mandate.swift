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

extension Stripe.Mandates {
    /// A Mandate is a record of the permission that your customer gives you to debit their payment method.
    public struct Mandate: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        public var customerAcceptance: CustomerAcceptance?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        public var multiUse: MultiUse?
        /// The account (if any) that the mandate is intended for.
        public var onBehalfOf: String?
        /// ID of the payment method associated with this mandate.
        @Expandable<Stripe.Ref.PaymentMethod> public var paymentMethod: String?
        public var paymentMethodDetails: PaymentMethodDetails?
        public var singleUse: SingleUse?
        /// The mandate status indicates whether or not you can use it to initiate a payment.
        public var status: Status?
        /// The type of the mandate.
        public var `type`: Type?

        public init(
            id: ID,
            object: String,
            customerAcceptance: CustomerAcceptance? = nil,
            livemode: Bool? = nil,
            multiUse: MultiUse? = nil,
            onBehalfOf: String? = nil,
            paymentMethod: String? = nil,
            paymentMethodDetails: PaymentMethodDetails? = nil,
            singleUse: SingleUse? = nil,
            status: Status? = nil,
            `type`: Type? = nil
        ) {
            self.id = id
            self.object = object
            self.customerAcceptance = customerAcceptance
            self.livemode = livemode
            self.multiUse = multiUse
            self.onBehalfOf = onBehalfOf
            self._paymentMethod = Expandable(id: paymentMethod)
            self.paymentMethodDetails = paymentMethodDetails
            self.singleUse = singleUse
            self.status = status
            self.`type` = `type`
        }

        /// The mandate status indicates whether or not you can use it to initiate a payment.
        public enum Status: String, Codable, Hashable, Sendable {
            case active
            case inactive
            case pending
        }

        /// The type of the mandate.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case multiUse = "multi_use"
            case singleUse = "single_use"
        }

        public struct CustomerAcceptance: Codable, Hashable, Sendable {
            /// The time that the customer accepts the mandate.
            public var acceptedAt: Date?
            public var offline: Offline?
            public var online: Online?
            /// The mandate includes the type of customer acceptance information, such as: `online` or `offline`.
            public var `type`: Type?

            public init(
                acceptedAt: Date? = nil,
                offline: Offline? = nil,
                online: Online? = nil,
                `type`: Type? = nil
            ) {
                self.acceptedAt = acceptedAt
                self.offline = offline
                self.online = online
                self.`type` = `type`
            }

            /// The mandate includes the type of customer acceptance information, such as: `online` or `offline`.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case offline
                case online
            }

            public struct Offline: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Online: Codable, Hashable, Sendable {
                /// The customer accepts the mandate from this IP address.
                public var ipAddress: String?
                /// The customer accepts the mandate using the user agent of the browser.
                public var userAgent: String?

                public init(
                    ipAddress: String? = nil,
                    userAgent: String? = nil
                ) {
                    self.ipAddress = ipAddress
                    self.userAgent = userAgent
                }
            }
        }

        public struct MultiUse: Codable, Hashable, Sendable {
            /// The amount of the payment on a multi use mandate.
            public var amount: Int?
            /// The currency of the payment on a multi use mandate.
            public var currency: Stripe.Currency?

            public init(
                amount: Int? = nil,
                currency: Stripe.Currency? = nil
            ) {
                self.amount = amount
                self.currency = currency
            }
        }

        public struct PaymentMethodDetails: Codable, Hashable, Sendable {
            /// This mandate corresponds with a specific payment method type.
            public var `type`: String?
            /// The payload `type` selects.
            public var details: Details

            fileprivate enum CodingKeys: String, CodingKey {
                case `type`
                case acssDebit
                case amazonPay
                case auBecsDebit
                case bacsDebit
                case blik
                case card
                case cashapp
                case kakaoPay
                case klarna
                case krCard
                case link
                case naverPay
                case nzBankAccount
                case paypal
                case payto
                case pix
                case revolutPay
                case sepaDebit
                case twint
                case upi
                case usBankAccount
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

            public struct AcssDebit: Codable, Hashable, Sendable {
                /// List of Stripe products where this mandate can be selected automatically.
                public var defaultFor: [DefaultFor]?
                /// Description of the interval.
                public var intervalDescription: String?
                /// Payment schedule for the mandate.
                public var paymentSchedule: PaymentSchedule?
                /// Transaction type of the mandate.
                public var transactionType: TransactionType?

                public init(
                    defaultFor: [DefaultFor]? = nil,
                    intervalDescription: String? = nil,
                    paymentSchedule: PaymentSchedule? = nil,
                    transactionType: TransactionType? = nil
                ) {
                    self.defaultFor = defaultFor
                    self.intervalDescription = intervalDescription
                    self.paymentSchedule = paymentSchedule
                    self.transactionType = transactionType
                }

                public enum DefaultFor: String, Codable, Hashable, Sendable {
                    case invoice
                    case subscription
                }

                /// Payment schedule for the mandate.
                public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                    case combined
                    case interval
                    case sporadic
                }

                /// Transaction type of the mandate.
                public enum TransactionType: String, Codable, Hashable, Sendable {
                    case business
                    case personal
                }
            }

            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// The URL of the mandate.
                public var url: String?

                public init(
                    url: String? = nil
                ) {
                    self.url = url
                }
            }

            public struct BacsDebit: Codable, Hashable, Sendable {
                /// The display name for the account on this mandate.
                public var displayName: String?
                /// The status of the mandate on the Bacs network.
                public var networkStatus: NetworkStatus?
                /// The unique reference identifying the mandate on the Bacs network.
                public var reference: String?
                /// When the mandate is revoked on the Bacs network this field displays the reason for the revocation.
                public var revocationReason: RevocationReason?
                /// The service user number for the account on this mandate.
                public var serviceUserNumber: String?
                /// The URL that will contain the mandate that the customer has signed.
                public var url: String?

                public init(
                    displayName: String? = nil,
                    networkStatus: NetworkStatus? = nil,
                    reference: String? = nil,
                    revocationReason: RevocationReason? = nil,
                    serviceUserNumber: String? = nil,
                    url: String? = nil
                ) {
                    self.displayName = displayName
                    self.networkStatus = networkStatus
                    self.reference = reference
                    self.revocationReason = revocationReason
                    self.serviceUserNumber = serviceUserNumber
                    self.url = url
                }

                /// The status of the mandate on the Bacs network.
                public enum NetworkStatus: String, Codable, Hashable, Sendable {
                    case accepted
                    case pending
                    case refused
                    case revoked
                }

                /// When the mandate is revoked on the Bacs network this field displays the reason for the revocation.
                public enum RevocationReason: String, Codable, Hashable, Sendable {
                    case accountClosed = "account_closed"
                    case bankAccountRestricted = "bank_account_restricted"
                    case bankOwnershipChanged = "bank_ownership_changed"
                    case couldNotProcess = "could_not_process"
                    case debitNotAuthorized = "debit_not_authorized"
                }
            }

            public struct Blik: Codable, Hashable, Sendable {
                /// Date at which the mandate expires.
                public var expiresAt: Date?
                /// Type of the mandate.
                public var `type`: String?

                public init(
                    expiresAt: Date? = nil,
                    `type`: String? = nil
                ) {
                    self.expiresAt = expiresAt
                    self.`type` = `type`
                }
            }

            public struct Card: Codable, Hashable, Sendable {
                public var india: India?

                public init(
                    india: India? = nil
                ) {
                    self.india = india
                }

                public struct India: Codable, Hashable, Sendable {
                    /// The reason why the mandate has an `inactive` status.
                    public var inactiveReason: InactiveReason?

                    public init(
                        inactiveReason: InactiveReason? = nil
                    ) {
                        self.inactiveReason = inactiveReason
                    }

                    /// The reason why the mandate has an `inactive` status.
                    public enum InactiveReason: String, Codable, Hashable, Sendable {
                        case canceled
                        case cardNotSupported = "card_not_supported"
                        case currencyNotSupported = "currency_not_supported"
                        case expired
                        case issuerNotSupported = "issuer_not_supported"
                        case processingError = "processing_error"
                        case undetermined
                    }
                }
            }

            public struct Cashapp: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct KakaoPay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Klarna: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct KrCard: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Link: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct NaverPay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct NzBankAccount: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Paypal: Codable, Hashable, Sendable {
                /// The PayPal Billing Agreement ID (BAID).
                public var billingAgreementId: String?
                /// PayPal account PayerID.
                public var payerId: String?

                public init(
                    billingAgreementId: String? = nil,
                    payerId: String? = nil
                ) {
                    self.billingAgreementId = billingAgreementId
                    self.payerId = payerId
                }
            }

            public struct Payto: Codable, Hashable, Sendable {
                /// Amount that will be collected.
                public var amount: Int?
                /// The type of amount that will be collected.
                public var amountType: AmountType?
                /// Date, in YYYY-MM-DD format, after which payments will not be collected.
                public var endDate: String?
                /// The periodicity at which payments will be collected.
                public var paymentSchedule: PaymentSchedule?
                /// The number of payments that will be made during a payment period.
                public var paymentsPerPeriod: Int?
                /// The purpose for which payments are made.
                public var purpose: Purpose?
                /// Date, in YYYY-MM-DD format, from which payments will be collected.
                public var startDate: String?

                public init(
                    amount: Int? = nil,
                    amountType: AmountType? = nil,
                    endDate: String? = nil,
                    paymentSchedule: PaymentSchedule? = nil,
                    paymentsPerPeriod: Int? = nil,
                    purpose: Purpose? = nil,
                    startDate: String? = nil
                ) {
                    self.amount = amount
                    self.amountType = amountType
                    self.endDate = endDate
                    self.paymentSchedule = paymentSchedule
                    self.paymentsPerPeriod = paymentsPerPeriod
                    self.purpose = purpose
                    self.startDate = startDate
                }

                /// The type of amount that will be collected.
                public enum AmountType: String, Codable, Hashable, Sendable {
                    case fixed
                    case maximum
                }

                /// The periodicity at which payments will be collected.
                public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                    case adhoc
                    case annual
                    case daily
                    case fortnightly
                    case monthly
                    case quarterly
                    case semiAnnual = "semi_annual"
                    case weekly
                }

                /// The purpose for which payments are made.
                public enum Purpose: String, Codable, Hashable, Sendable {
                    case dependantSupport = "dependant_support"
                    case government
                    case loan
                    case mortgage
                    case other
                    case pension
                    case personal
                    case retail
                    case salary
                    case tax
                    case utility
                }
            }

            public struct Pix: Codable, Hashable, Sendable {
                /// Determines if the amount includes the IOF tax.
                public var amountIncludesIof: AmountIncludesIof?
                /// Type of amount.
                public var amountType: AmountType?
                /// Date when the mandate expires and no further payments will be charged, in `YYYY-MM-DD`.
                public var endDate: String?
                /// Schedule at which the future payments will be charged.
                public var paymentSchedule: PaymentSchedule?
                /// Subscription name displayed to buyers in their bank app.
                public var reference: String?
                /// Start date of the mandate, in `YYYY-MM-DD`.
                public var startDate: String?

                public init(
                    amountIncludesIof: AmountIncludesIof? = nil,
                    amountType: AmountType? = nil,
                    endDate: String? = nil,
                    paymentSchedule: PaymentSchedule? = nil,
                    reference: String? = nil,
                    startDate: String? = nil
                ) {
                    self.amountIncludesIof = amountIncludesIof
                    self.amountType = amountType
                    self.endDate = endDate
                    self.paymentSchedule = paymentSchedule
                    self.reference = reference
                    self.startDate = startDate
                }

                /// Determines if the amount includes the IOF tax.
                public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                    case always
                    case never
                }

                /// Type of amount.
                public enum AmountType: String, Codable, Hashable, Sendable {
                    case fixed
                    case maximum
                }

                /// Schedule at which the future payments will be charged.
                public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                    case halfyearly
                    case monthly
                    case quarterly
                    case weekly
                    case yearly
                }
            }

            public struct RevolutPay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct SepaDebit: Codable, Hashable, Sendable {
                /// The unique reference of the mandate.
                public var reference: String?
                /// The URL of the mandate.
                public var url: String?

                public init(
                    reference: String? = nil,
                    url: String? = nil
                ) {
                    self.reference = reference
                    self.url = url
                }
            }

            public struct Twint: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Upi: Codable, Hashable, Sendable {
                /// Amount to be charged for future payments.
                public var amount: Int?
                /// One of `fixed` or `maximum`.
                public var amountType: AmountType?
                /// A description of the mandate or subscription that is meant to be displayed to the customer.
                public var description: String?
                /// End date of the mandate or subscription.
                public var endDate: Date?

                public init(
                    amount: Int? = nil,
                    amountType: AmountType? = nil,
                    description: String? = nil,
                    endDate: Date? = nil
                ) {
                    self.amount = amount
                    self.amountType = amountType
                    self.description = description
                    self.endDate = endDate
                }

                /// One of `fixed` or `maximum`.
                public enum AmountType: String, Codable, Hashable, Sendable {
                    case fixed
                    case maximum
                }
            }

            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Mandate collection method.
                public var collectionMethod: String?

                public init(
                    collectionMethod: String? = nil
                ) {
                    self.collectionMethod = collectionMethod
                }
            }

            /// The payload `type` selects; `unknown` carries a type this package does not model.
            public indirect enum Details: Hashable, Sendable {
                case acssDebit(AcssDebit)
                case amazonPay(AmazonPay)
                case auBecsDebit(AuBecsDebit)
                case bacsDebit(BacsDebit)
                case blik(Blik)
                case card(Card)
                case cashapp(Cashapp)
                case kakaoPay(KakaoPay)
                case klarna(Klarna)
                case krCard(KrCard)
                case link(Link)
                case naverPay(NaverPay)
                case nzBankAccount(NzBankAccount)
                case paypal(Paypal)
                case payto(Payto)
                case pix(Pix)
                case revolutPay(RevolutPay)
                case sepaDebit(SepaDebit)
                case twint(Twint)
                case upi(Upi)
                case usBankAccount(UsBankAccount)
                case unknown(type: String)

                public var acssDebit: AcssDebit? {
                    if case .acssDebit(let value) = self { return value }
                    return nil
                }
                public var amazonPay: AmazonPay? {
                    if case .amazonPay(let value) = self { return value }
                    return nil
                }
                public var auBecsDebit: AuBecsDebit? {
                    if case .auBecsDebit(let value) = self { return value }
                    return nil
                }
                public var bacsDebit: BacsDebit? {
                    if case .bacsDebit(let value) = self { return value }
                    return nil
                }
                public var blik: Blik? {
                    if case .blik(let value) = self { return value }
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
                public var kakaoPay: KakaoPay? {
                    if case .kakaoPay(let value) = self { return value }
                    return nil
                }
                public var klarna: Klarna? {
                    if case .klarna(let value) = self { return value }
                    return nil
                }
                public var krCard: KrCard? {
                    if case .krCard(let value) = self { return value }
                    return nil
                }
                public var link: Link? {
                    if case .link(let value) = self { return value }
                    return nil
                }
                public var naverPay: NaverPay? {
                    if case .naverPay(let value) = self { return value }
                    return nil
                }
                public var nzBankAccount: NzBankAccount? {
                    if case .nzBankAccount(let value) = self { return value }
                    return nil
                }
                public var paypal: Paypal? {
                    if case .paypal(let value) = self { return value }
                    return nil
                }
                public var payto: Payto? {
                    if case .payto(let value) = self { return value }
                    return nil
                }
                public var pix: Pix? {
                    if case .pix(let value) = self { return value }
                    return nil
                }
                public var revolutPay: RevolutPay? {
                    if case .revolutPay(let value) = self { return value }
                    return nil
                }
                public var sepaDebit: SepaDebit? {
                    if case .sepaDebit(let value) = self { return value }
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
                public var usBankAccount: UsBankAccount? {
                    if case .usBankAccount(let value) = self { return value }
                    return nil
                }

                fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                    switch type {
                    case "acss_debit":
                        if let value = try container.decodeIfPresent(AcssDebit.self, forKey: .acssDebit) {
                            self = .acssDebit(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "amazon_pay":
                        if let value = try container.decodeIfPresent(AmazonPay.self, forKey: .amazonPay) {
                            self = .amazonPay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "au_becs_debit":
                        if let value = try container.decodeIfPresent(AuBecsDebit.self, forKey: .auBecsDebit) {
                            self = .auBecsDebit(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "bacs_debit":
                        if let value = try container.decodeIfPresent(BacsDebit.self, forKey: .bacsDebit) {
                            self = .bacsDebit(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "blik":
                        if let value = try container.decodeIfPresent(Blik.self, forKey: .blik) {
                            self = .blik(value)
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
                    case "kakao_pay":
                        if let value = try container.decodeIfPresent(KakaoPay.self, forKey: .kakaoPay) {
                            self = .kakaoPay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "klarna":
                        if let value = try container.decodeIfPresent(Klarna.self, forKey: .klarna) {
                            self = .klarna(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "kr_card":
                        if let value = try container.decodeIfPresent(KrCard.self, forKey: .krCard) {
                            self = .krCard(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "link":
                        if let value = try container.decodeIfPresent(Link.self, forKey: .link) {
                            self = .link(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "naver_pay":
                        if let value = try container.decodeIfPresent(NaverPay.self, forKey: .naverPay) {
                            self = .naverPay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "nz_bank_account":
                        if let value = try container.decodeIfPresent(NzBankAccount.self, forKey: .nzBankAccount) {
                            self = .nzBankAccount(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "paypal":
                        if let value = try container.decodeIfPresent(Paypal.self, forKey: .paypal) {
                            self = .paypal(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "payto":
                        if let value = try container.decodeIfPresent(Payto.self, forKey: .payto) {
                            self = .payto(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "pix":
                        if let value = try container.decodeIfPresent(Pix.self, forKey: .pix) {
                            self = .pix(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "revolut_pay":
                        if let value = try container.decodeIfPresent(RevolutPay.self, forKey: .revolutPay) {
                            self = .revolutPay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "sepa_debit":
                        if let value = try container.decodeIfPresent(SepaDebit.self, forKey: .sepaDebit) {
                            self = .sepaDebit(value)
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
                    case "us_bank_account":
                        if let value = try container.decodeIfPresent(UsBankAccount.self, forKey: .usBankAccount) {
                            self = .usBankAccount(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    default: self = .unknown(type: type)
                    }
                }

                fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                    switch self {
                    case .acssDebit(let value): try container.encode(value, forKey: .acssDebit)
                    case .amazonPay(let value): try container.encode(value, forKey: .amazonPay)
                    case .auBecsDebit(let value): try container.encode(value, forKey: .auBecsDebit)
                    case .bacsDebit(let value): try container.encode(value, forKey: .bacsDebit)
                    case .blik(let value): try container.encode(value, forKey: .blik)
                    case .card(let value): try container.encode(value, forKey: .card)
                    case .cashapp(let value): try container.encode(value, forKey: .cashapp)
                    case .kakaoPay(let value): try container.encode(value, forKey: .kakaoPay)
                    case .klarna(let value): try container.encode(value, forKey: .klarna)
                    case .krCard(let value): try container.encode(value, forKey: .krCard)
                    case .link(let value): try container.encode(value, forKey: .link)
                    case .naverPay(let value): try container.encode(value, forKey: .naverPay)
                    case .nzBankAccount(let value): try container.encode(value, forKey: .nzBankAccount)
                    case .paypal(let value): try container.encode(value, forKey: .paypal)
                    case .payto(let value): try container.encode(value, forKey: .payto)
                    case .pix(let value): try container.encode(value, forKey: .pix)
                    case .revolutPay(let value): try container.encode(value, forKey: .revolutPay)
                    case .sepaDebit(let value): try container.encode(value, forKey: .sepaDebit)
                    case .twint(let value): try container.encode(value, forKey: .twint)
                    case .upi(let value): try container.encode(value, forKey: .upi)
                    case .usBankAccount(let value): try container.encode(value, forKey: .usBankAccount)
                    default: break
                    }
                }
            }
        }

        public struct SingleUse: Codable, Hashable, Sendable {
            /// The amount of the payment on a single use mandate.
            public var amount: Int?
            /// The currency of the payment on a single use mandate.
            public var currency: Stripe.Currency?

            public init(
                amount: Int? = nil,
                currency: Stripe.Currency? = nil
            ) {
                self.amount = amount
                self.currency = currency
            }
        }
    }
}

extension Stripe.Ref.Mandate: Stripe.ResourceReference {
    public typealias Model = Stripe.Mandates.Mandate
}
