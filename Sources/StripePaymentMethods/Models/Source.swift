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

/// `Source` objects allow you to accept a variety of payment methods.
public struct Source: Codable, Hashable, Sendable, Identifiable {
    public typealias ID = String
    public let id: ID
    /// String representing the object's type.
    public let object: String
    /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
    public var allowRedisplay: AllowRedisplay?
    /// A positive integer in the smallest currency unit (that is, 100 cents for $1.00, or 1 for ¥1, Japanese Yen being a.
    public var amount: Int?
    /// The client secret of the source.
    public var clientSecret: String?
    public var codeVerification: CodeVerification?
    /// Time at which the object was created.
    public var created: Date?
    /// Three-letter ISO code for the currency associated with the source.
    public var currency: Stripe.Currency?
    /// The ID of the customer to which this source is attached.
    public var customer: String?
    /// The authentication `flow` of the source.
    public var flow: String?
    /// If the object exists in live mode, the value is `true`.
    public var livemode: Bool?
    /// Set of key-value pairs that you can attach to an object.
    public var metadata: [String: String]?
    /// Information about the owner of the payment instrument that may be used or required by particular source types.
    public var owner: Owner?
    public var receiver: Receiver?
    public var redirect: Redirect?
    public var sourceOrder: SourceOrder?
    /// Extra information about a source.
    public var statementDescriptor: String?
    /// The status of the source, one of `canceled`, `chargeable`, `consumed`, `failed`, or `pending`.
    public var status: String?
    /// The `type` of the source.
    public var `type`: Type?
    /// The payload `type` selects.
    public var details: Details
    /// Either `reusable` or `single_use`.
    public var usage: String?

    fileprivate enum CodingKeys: String, CodingKey {
        case id
        case object
        case allowRedisplay
        case amount
        case clientSecret
        case codeVerification
        case created
        case currency
        case customer
        case flow
        case livemode
        case metadata
        case owner
        case receiver
        case redirect
        case sourceOrder
        case statementDescriptor
        case status
        case `type`
        case usage
        case achCreditTransfer
        case achDebit
        case acssDebit
        case alipay
        case auBecsDebit
        case bancontact
        case card
        case cardPresent
        case eps
        case giropay
        case ideal
        case klarna
        case multibanco
        case p24
        case sepaCreditTransfer
        case sepaDebit
        case sofort
        case threeDSecure
        case wechat
    }

    public init(
        id: ID,
        object: String,
        allowRedisplay: AllowRedisplay? = nil,
        amount: Int? = nil,
        clientSecret: String? = nil,
        codeVerification: CodeVerification? = nil,
        created: Date? = nil,
        currency: Stripe.Currency? = nil,
        customer: String? = nil,
        flow: String? = nil,
        livemode: Bool? = nil,
        metadata: [String: String]? = nil,
        owner: Owner? = nil,
        receiver: Receiver? = nil,
        redirect: Redirect? = nil,
        sourceOrder: SourceOrder? = nil,
        statementDescriptor: String? = nil,
        status: String? = nil,
        `type`: Type? = nil,
        details: Details,
        usage: String? = nil
    ) {
        self.id = id
        self.object = object
        self.allowRedisplay = allowRedisplay
        self.amount = amount
        self.clientSecret = clientSecret
        self.codeVerification = codeVerification
        self.created = created
        self.currency = currency
        self.customer = customer
        self.flow = flow
        self.livemode = livemode
        self.metadata = metadata
        self.owner = owner
        self.receiver = receiver
        self.redirect = redirect
        self.sourceOrder = sourceOrder
        self.statementDescriptor = statementDescriptor
        self.status = status
        self.`type` = `type`
        self.details = details
        self.usage = usage
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(ID.self, forKey: .id)
        self.object = try container.decode(String.self, forKey: .object)
        self.allowRedisplay = try container.decodeIfPresent(AllowRedisplay.self, forKey: .allowRedisplay)
        self.amount = try container.decodeIfPresent(Int.self, forKey: .amount)
        self.clientSecret = try container.decodeIfPresent(String.self, forKey: .clientSecret)
        self.codeVerification = try container.decodeIfPresent(CodeVerification.self, forKey: .codeVerification)
        self.created = try container.decodeIfPresent(Date.self, forKey: .created)
        self.currency = try container.decodeIfPresent(Stripe.Currency.self, forKey: .currency)
        self.customer = try container.decodeIfPresent(String.self, forKey: .customer)
        self.flow = try container.decodeIfPresent(String.self, forKey: .flow)
        self.livemode = try container.decodeIfPresent(Bool.self, forKey: .livemode)
        self.metadata = try container.decodeIfPresent([String: String].self, forKey: .metadata)
        self.owner = try container.decodeIfPresent(Owner.self, forKey: .owner)
        self.receiver = try container.decodeIfPresent(Receiver.self, forKey: .receiver)
        self.redirect = try container.decodeIfPresent(Redirect.self, forKey: .redirect)
        self.sourceOrder = try container.decodeIfPresent(SourceOrder.self, forKey: .sourceOrder)
        self.statementDescriptor = try container.decodeIfPresent(String.self, forKey: .statementDescriptor)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
        self.usage = try container.decodeIfPresent(String.self, forKey: .usage)
        self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(object, forKey: .object)
        try container.encodeIfPresent(allowRedisplay, forKey: .allowRedisplay)
        try container.encodeIfPresent(amount, forKey: .amount)
        try container.encodeIfPresent(clientSecret, forKey: .clientSecret)
        try container.encodeIfPresent(codeVerification, forKey: .codeVerification)
        try container.encodeIfPresent(created, forKey: .created)
        try container.encodeIfPresent(currency, forKey: .currency)
        try container.encodeIfPresent(customer, forKey: .customer)
        try container.encodeIfPresent(flow, forKey: .flow)
        try container.encodeIfPresent(livemode, forKey: .livemode)
        try container.encodeIfPresent(metadata, forKey: .metadata)
        try container.encodeIfPresent(owner, forKey: .owner)
        try container.encodeIfPresent(receiver, forKey: .receiver)
        try container.encodeIfPresent(redirect, forKey: .redirect)
        try container.encodeIfPresent(sourceOrder, forKey: .sourceOrder)
        try container.encodeIfPresent(statementDescriptor, forKey: .statementDescriptor)
        try container.encodeIfPresent(status, forKey: .status)
        try container.encodeIfPresent(`type`, forKey: .`type`)
        try container.encodeIfPresent(usage, forKey: .usage)
        try details.encode(into: &container)
    }

    /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
    public enum AllowRedisplay: String, Codable, Hashable, Sendable {
        case always
        case limited
        case unspecified
    }

    /// The `type` of the source.
    public enum `Type`: String, Codable, Hashable, Sendable {
        case achCreditTransfer = "ach_credit_transfer"
        case achDebit = "ach_debit"
        case acssDebit = "acss_debit"
        case alipay
        case auBecsDebit = "au_becs_debit"
        case bancontact
        case card
        case cardPresent = "card_present"
        case eps
        case giropay
        case ideal
        case klarna
        case multibanco
        case p24
        case sepaCreditTransfer = "sepa_credit_transfer"
        case sepaDebit = "sepa_debit"
        case sofort
        case threeDSecure = "three_d_secure"
        case wechat
    }

    public struct AchCreditTransfer: Codable, Hashable, Sendable {
        public var accountNumber: String?
        public var bankName: String?
        public var fingerprint: String?
        public var refundAccountHolderName: String?
        public var refundAccountHolderType: String?
        public var refundRoutingNumber: String?
        public var routingNumber: String?
        public var swiftCode: String?

        public init(
            accountNumber: String? = nil,
            bankName: String? = nil,
            fingerprint: String? = nil,
            refundAccountHolderName: String? = nil,
            refundAccountHolderType: String? = nil,
            refundRoutingNumber: String? = nil,
            routingNumber: String? = nil,
            swiftCode: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.bankName = bankName
            self.fingerprint = fingerprint
            self.refundAccountHolderName = refundAccountHolderName
            self.refundAccountHolderType = refundAccountHolderType
            self.refundRoutingNumber = refundRoutingNumber
            self.routingNumber = routingNumber
            self.swiftCode = swiftCode
        }
    }

    public struct AchDebit: Codable, Hashable, Sendable {
        public var bankName: String?
        public var country: String?
        public var fingerprint: String?
        public var last4: String?
        public var routingNumber: String?
        public var `type`: String?

        public init(
            bankName: String? = nil,
            country: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            routingNumber: String? = nil,
            `type`: String? = nil
        ) {
            self.bankName = bankName
            self.country = country
            self.fingerprint = fingerprint
            self.last4 = last4
            self.routingNumber = routingNumber
            self.`type` = `type`
        }
    }

    public struct AcssDebit: Codable, Hashable, Sendable {
        public var bankAddressCity: String?
        public var bankAddressLine1: String?
        public var bankAddressLine2: String?
        public var bankAddressPostalCode: String?
        public var bankName: String?
        public var category: String?
        public var country: String?
        public var fingerprint: String?
        public var last4: String?
        public var routingNumber: String?

        public init(
            bankAddressCity: String? = nil,
            bankAddressLine1: String? = nil,
            bankAddressLine2: String? = nil,
            bankAddressPostalCode: String? = nil,
            bankName: String? = nil,
            category: String? = nil,
            country: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            routingNumber: String? = nil
        ) {
            self.bankAddressCity = bankAddressCity
            self.bankAddressLine1 = bankAddressLine1
            self.bankAddressLine2 = bankAddressLine2
            self.bankAddressPostalCode = bankAddressPostalCode
            self.bankName = bankName
            self.category = category
            self.country = country
            self.fingerprint = fingerprint
            self.last4 = last4
            self.routingNumber = routingNumber
        }
    }

    public struct Alipay: Codable, Hashable, Sendable {
        public var dataString: String?
        public var nativeUrl: String?
        public var statementDescriptor: String?

        public init(
            dataString: String? = nil,
            nativeUrl: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.dataString = dataString
            self.nativeUrl = nativeUrl
            self.statementDescriptor = statementDescriptor
        }
    }

    public struct AuBecsDebit: Codable, Hashable, Sendable {
        public var bsbNumber: String?
        public var fingerprint: String?
        public var last4: String?

        public init(
            bsbNumber: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil
        ) {
            self.bsbNumber = bsbNumber
            self.fingerprint = fingerprint
            self.last4 = last4
        }
    }

    public struct Bancontact: Codable, Hashable, Sendable {
        public var bankCode: String?
        public var bankName: String?
        public var bic: String?
        public var ibanLast4: String?
        public var preferredLanguage: String?
        public var statementDescriptor: String?

        public init(
            bankCode: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            ibanLast4: String? = nil,
            preferredLanguage: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self.ibanLast4 = ibanLast4
            self.preferredLanguage = preferredLanguage
            self.statementDescriptor = statementDescriptor
        }
    }

    public struct Card: Codable, Hashable, Sendable {
        public var addressLine1Check: String?
        public var addressZipCheck: String?
        public var brand: String?
        public var country: String?
        public var cvcCheck: String?
        public var description: String?
        public var dynamicLast4: String?
        public var expMonth: Int?
        public var expYear: Int?
        public var fingerprint: String?
        public var funding: String?
        public var iin: String?
        public var issuer: String?
        public var last4: String?
        public var name: String?
        public var threeDSecure: String?
        public var tokenizationMethod: String?

        public init(
            addressLine1Check: String? = nil,
            addressZipCheck: String? = nil,
            brand: String? = nil,
            country: String? = nil,
            cvcCheck: String? = nil,
            description: String? = nil,
            dynamicLast4: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            iin: String? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            name: String? = nil,
            threeDSecure: String? = nil,
            tokenizationMethod: String? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressZipCheck = addressZipCheck
            self.brand = brand
            self.country = country
            self.cvcCheck = cvcCheck
            self.description = description
            self.dynamicLast4 = dynamicLast4
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.iin = iin
            self.issuer = issuer
            self.last4 = last4
            self.name = name
            self.threeDSecure = threeDSecure
            self.tokenizationMethod = tokenizationMethod
        }
    }

    public struct CardPresent: Codable, Hashable, Sendable {
        public var applicationCryptogram: String?
        public var applicationPreferredName: String?
        public var authorizationCode: String?
        public var authorizationResponseCode: String?
        public var brand: String?
        public var country: String?
        public var cvmType: String?
        public var dataType: String?
        public var dedicatedFileName: String?
        public var description: String?
        public var emvAuthData: String?
        public var evidenceCustomerSignature: String?
        public var evidenceTransactionCertificate: String?
        public var expMonth: Int?
        public var expYear: Int?
        public var fingerprint: String?
        public var funding: String?
        public var iin: String?
        public var issuer: String?
        public var last4: String?
        public var posDeviceId: String?
        public var posEntryMode: String?
        public var readMethod: String?
        public var reader: String?
        public var terminalVerificationResults: String?
        public var transactionStatusInformation: String?

        public init(
            applicationCryptogram: String? = nil,
            applicationPreferredName: String? = nil,
            authorizationCode: String? = nil,
            authorizationResponseCode: String? = nil,
            brand: String? = nil,
            country: String? = nil,
            cvmType: String? = nil,
            dataType: String? = nil,
            dedicatedFileName: String? = nil,
            description: String? = nil,
            emvAuthData: String? = nil,
            evidenceCustomerSignature: String? = nil,
            evidenceTransactionCertificate: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            iin: String? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            posDeviceId: String? = nil,
            posEntryMode: String? = nil,
            readMethod: String? = nil,
            reader: String? = nil,
            terminalVerificationResults: String? = nil,
            transactionStatusInformation: String? = nil
        ) {
            self.applicationCryptogram = applicationCryptogram
            self.applicationPreferredName = applicationPreferredName
            self.authorizationCode = authorizationCode
            self.authorizationResponseCode = authorizationResponseCode
            self.brand = brand
            self.country = country
            self.cvmType = cvmType
            self.dataType = dataType
            self.dedicatedFileName = dedicatedFileName
            self.description = description
            self.emvAuthData = emvAuthData
            self.evidenceCustomerSignature = evidenceCustomerSignature
            self.evidenceTransactionCertificate = evidenceTransactionCertificate
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.iin = iin
            self.issuer = issuer
            self.last4 = last4
            self.posDeviceId = posDeviceId
            self.posEntryMode = posEntryMode
            self.readMethod = readMethod
            self.reader = reader
            self.terminalVerificationResults = terminalVerificationResults
            self.transactionStatusInformation = transactionStatusInformation
        }
    }

    public struct CodeVerification: Codable, Hashable, Sendable {
        /// The number of attempts remaining to authenticate the source object with a verification code.
        public var attemptsRemaining: Int?
        /// The status of the code verification, either `pending` (awaiting verification, `attempts_remaining` should be greater.
        public var status: String?

        public init(
            attemptsRemaining: Int? = nil,
            status: String? = nil
        ) {
            self.attemptsRemaining = attemptsRemaining
            self.status = status
        }
    }

    public struct Eps: Codable, Hashable, Sendable {
        public var reference: String?
        public var statementDescriptor: String?

        public init(
            reference: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.reference = reference
            self.statementDescriptor = statementDescriptor
        }
    }

    public struct Giropay: Codable, Hashable, Sendable {
        public var bankCode: String?
        public var bankName: String?
        public var bic: String?
        public var statementDescriptor: String?

        public init(
            bankCode: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self.statementDescriptor = statementDescriptor
        }
    }

    public struct Ideal: Codable, Hashable, Sendable {
        public var bank: String?
        public var bic: String?
        public var ibanLast4: String?
        public var statementDescriptor: String?

        public init(
            bank: String? = nil,
            bic: String? = nil,
            ibanLast4: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.bank = bank
            self.bic = bic
            self.ibanLast4 = ibanLast4
            self.statementDescriptor = statementDescriptor
        }
    }

    public struct Klarna: Codable, Hashable, Sendable {
        public var backgroundImageUrl: String?
        public var clientToken: String?
        public var firstName: String?
        public var lastName: String?
        public var locale: String?
        public var logoUrl: String?
        public var pageTitle: String?
        public var payLaterAssetUrlsDescriptive: String?
        public var payLaterAssetUrlsStandard: String?
        public var payLaterName: String?
        public var payLaterRedirectUrl: String?
        public var payNowAssetUrlsDescriptive: String?
        public var payNowAssetUrlsStandard: String?
        public var payNowName: String?
        public var payNowRedirectUrl: String?
        public var payOverTimeAssetUrlsDescriptive: String?
        public var payOverTimeAssetUrlsStandard: String?
        public var payOverTimeName: String?
        public var payOverTimeRedirectUrl: String?
        public var paymentMethodCategories: String?
        public var purchaseCountry: String?
        public var purchaseType: String?
        public var redirectUrl: String?
        public var shippingDelay: Int?
        public var shippingFirstName: String?
        public var shippingLastName: String?

        public init(
            backgroundImageUrl: String? = nil,
            clientToken: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            locale: String? = nil,
            logoUrl: String? = nil,
            pageTitle: String? = nil,
            payLaterAssetUrlsDescriptive: String? = nil,
            payLaterAssetUrlsStandard: String? = nil,
            payLaterName: String? = nil,
            payLaterRedirectUrl: String? = nil,
            payNowAssetUrlsDescriptive: String? = nil,
            payNowAssetUrlsStandard: String? = nil,
            payNowName: String? = nil,
            payNowRedirectUrl: String? = nil,
            payOverTimeAssetUrlsDescriptive: String? = nil,
            payOverTimeAssetUrlsStandard: String? = nil,
            payOverTimeName: String? = nil,
            payOverTimeRedirectUrl: String? = nil,
            paymentMethodCategories: String? = nil,
            purchaseCountry: String? = nil,
            purchaseType: String? = nil,
            redirectUrl: String? = nil,
            shippingDelay: Int? = nil,
            shippingFirstName: String? = nil,
            shippingLastName: String? = nil
        ) {
            self.backgroundImageUrl = backgroundImageUrl
            self.clientToken = clientToken
            self.firstName = firstName
            self.lastName = lastName
            self.locale = locale
            self.logoUrl = logoUrl
            self.pageTitle = pageTitle
            self.payLaterAssetUrlsDescriptive = payLaterAssetUrlsDescriptive
            self.payLaterAssetUrlsStandard = payLaterAssetUrlsStandard
            self.payLaterName = payLaterName
            self.payLaterRedirectUrl = payLaterRedirectUrl
            self.payNowAssetUrlsDescriptive = payNowAssetUrlsDescriptive
            self.payNowAssetUrlsStandard = payNowAssetUrlsStandard
            self.payNowName = payNowName
            self.payNowRedirectUrl = payNowRedirectUrl
            self.payOverTimeAssetUrlsDescriptive = payOverTimeAssetUrlsDescriptive
            self.payOverTimeAssetUrlsStandard = payOverTimeAssetUrlsStandard
            self.payOverTimeName = payOverTimeName
            self.payOverTimeRedirectUrl = payOverTimeRedirectUrl
            self.paymentMethodCategories = paymentMethodCategories
            self.purchaseCountry = purchaseCountry
            self.purchaseType = purchaseType
            self.redirectUrl = redirectUrl
            self.shippingDelay = shippingDelay
            self.shippingFirstName = shippingFirstName
            self.shippingLastName = shippingLastName
        }
    }

    public struct Multibanco: Codable, Hashable, Sendable {
        public var entity: String?
        public var reference: String?
        public var refundAccountHolderAddressCity: String?
        public var refundAccountHolderAddressCountry: String?
        public var refundAccountHolderAddressLine1: String?
        public var refundAccountHolderAddressLine2: String?
        public var refundAccountHolderAddressPostalCode: String?
        public var refundAccountHolderAddressState: String?
        public var refundAccountHolderName: String?
        public var refundIban: String?

        public init(
            entity: String? = nil,
            reference: String? = nil,
            refundAccountHolderAddressCity: String? = nil,
            refundAccountHolderAddressCountry: String? = nil,
            refundAccountHolderAddressLine1: String? = nil,
            refundAccountHolderAddressLine2: String? = nil,
            refundAccountHolderAddressPostalCode: String? = nil,
            refundAccountHolderAddressState: String? = nil,
            refundAccountHolderName: String? = nil,
            refundIban: String? = nil
        ) {
            self.entity = entity
            self.reference = reference
            self.refundAccountHolderAddressCity = refundAccountHolderAddressCity
            self.refundAccountHolderAddressCountry = refundAccountHolderAddressCountry
            self.refundAccountHolderAddressLine1 = refundAccountHolderAddressLine1
            self.refundAccountHolderAddressLine2 = refundAccountHolderAddressLine2
            self.refundAccountHolderAddressPostalCode = refundAccountHolderAddressPostalCode
            self.refundAccountHolderAddressState = refundAccountHolderAddressState
            self.refundAccountHolderName = refundAccountHolderName
            self.refundIban = refundIban
        }
    }

    public struct Owner: Codable, Hashable, Sendable {
        /// Owner's address.
        public var address: Address?
        /// Owner's email address.
        public var email: String?
        /// Owner's full name.
        public var name: String?
        /// Owner's phone number (including extension).
        public var phone: String?
        /// Verified owner's address.
        public var verifiedAddress: Address?
        /// Verified owner's email address.
        public var verifiedEmail: String?
        /// Verified owner's full name.
        public var verifiedName: String?
        /// Verified owner's phone number (including extension).
        public var verifiedPhone: String?

        public init(
            address: Address? = nil,
            email: String? = nil,
            name: String? = nil,
            phone: String? = nil,
            verifiedAddress: Address? = nil,
            verifiedEmail: String? = nil,
            verifiedName: String? = nil,
            verifiedPhone: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.verifiedAddress = verifiedAddress
            self.verifiedEmail = verifiedEmail
            self.verifiedName = verifiedName
            self.verifiedPhone = verifiedPhone
        }
    }

    public struct P24: Codable, Hashable, Sendable {
        public var reference: String?

        public init(
            reference: String? = nil
        ) {
            self.reference = reference
        }
    }

    public struct Receiver: Codable, Hashable, Sendable {
        /// The address of the receiver source.
        public var address: String?
        /// The total amount that was moved to your balance.
        public var amountCharged: Int?
        /// The total amount received by the receiver source.
        public var amountReceived: Int?
        /// The total amount that was returned to the customer.
        public var amountReturned: Int?
        /// Type of refund attribute method, one of `email`, `manual`, or `none`.
        public var refundAttributesMethod: String?
        /// Type of refund attribute status, one of `missing`, `requested`, or `available`.
        public var refundAttributesStatus: String?

        public init(
            address: String? = nil,
            amountCharged: Int? = nil,
            amountReceived: Int? = nil,
            amountReturned: Int? = nil,
            refundAttributesMethod: String? = nil,
            refundAttributesStatus: String? = nil
        ) {
            self.address = address
            self.amountCharged = amountCharged
            self.amountReceived = amountReceived
            self.amountReturned = amountReturned
            self.refundAttributesMethod = refundAttributesMethod
            self.refundAttributesStatus = refundAttributesStatus
        }
    }

    public struct Redirect: Codable, Hashable, Sendable {
        /// The failure reason for the redirect, either `user_abort` (the customer aborted or dropped out of the redirect flow).
        public var failureReason: String?
        /// The URL you provide to redirect the customer to after they authenticated their payment.
        public var returnUrl: String?
        /// The status of the redirect, either `pending` (ready to be used by your customer to authenticate the transaction).
        public var status: String?
        /// The URL provided to you to redirect a customer to as part of a `redirect` authentication flow.
        public var url: String?

        public init(
            failureReason: String? = nil,
            returnUrl: String? = nil,
            status: String? = nil,
            url: String? = nil
        ) {
            self.failureReason = failureReason
            self.returnUrl = returnUrl
            self.status = status
            self.url = url
        }
    }

    public struct SepaCreditTransfer: Codable, Hashable, Sendable {
        public var bankName: String?
        public var bic: String?
        public var iban: String?
        public var refundAccountHolderAddressCity: String?
        public var refundAccountHolderAddressCountry: String?
        public var refundAccountHolderAddressLine1: String?
        public var refundAccountHolderAddressLine2: String?
        public var refundAccountHolderAddressPostalCode: String?
        public var refundAccountHolderAddressState: String?
        public var refundAccountHolderName: String?
        public var refundIban: String?

        public init(
            bankName: String? = nil,
            bic: String? = nil,
            iban: String? = nil,
            refundAccountHolderAddressCity: String? = nil,
            refundAccountHolderAddressCountry: String? = nil,
            refundAccountHolderAddressLine1: String? = nil,
            refundAccountHolderAddressLine2: String? = nil,
            refundAccountHolderAddressPostalCode: String? = nil,
            refundAccountHolderAddressState: String? = nil,
            refundAccountHolderName: String? = nil,
            refundIban: String? = nil
        ) {
            self.bankName = bankName
            self.bic = bic
            self.iban = iban
            self.refundAccountHolderAddressCity = refundAccountHolderAddressCity
            self.refundAccountHolderAddressCountry = refundAccountHolderAddressCountry
            self.refundAccountHolderAddressLine1 = refundAccountHolderAddressLine1
            self.refundAccountHolderAddressLine2 = refundAccountHolderAddressLine2
            self.refundAccountHolderAddressPostalCode = refundAccountHolderAddressPostalCode
            self.refundAccountHolderAddressState = refundAccountHolderAddressState
            self.refundAccountHolderName = refundAccountHolderName
            self.refundIban = refundIban
        }
    }

    public struct SepaDebit: Codable, Hashable, Sendable {
        public var bankCode: String?
        public var branchCode: String?
        public var country: String?
        public var fingerprint: String?
        public var last4: String?
        public var mandateReference: String?
        public var mandateUrl: String?

        public init(
            bankCode: String? = nil,
            branchCode: String? = nil,
            country: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandateReference: String? = nil,
            mandateUrl: String? = nil
        ) {
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.country = country
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandateReference = mandateReference
            self.mandateUrl = mandateUrl
        }
    }

    public struct Sofort: Codable, Hashable, Sendable {
        public var bankCode: String?
        public var bankName: String?
        public var bic: String?
        public var country: String?
        public var ibanLast4: String?
        public var preferredLanguage: String?
        public var statementDescriptor: String?

        public init(
            bankCode: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            country: String? = nil,
            ibanLast4: String? = nil,
            preferredLanguage: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self.country = country
            self.ibanLast4 = ibanLast4
            self.preferredLanguage = preferredLanguage
            self.statementDescriptor = statementDescriptor
        }
    }

    public struct SourceOrder: Codable, Hashable, Sendable {
        /// A positive integer in the smallest currency unit (that is, 100 cents for $1.00, or 1 for ¥1, Japanese Yen being a.
        public var amount: Int?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// The email address of the customer placing the order.
        public var email: String?
        /// List of items constituting the order.
        public var items: [Items]?
        public var shipping: ShippingLabel?

        public init(
            amount: Int? = nil,
            currency: Stripe.Currency? = nil,
            email: String? = nil,
            items: [Items]? = nil,
            shipping: ShippingLabel? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.email = email
            self.items = items
            self.shipping = shipping
        }

        public struct Items: Codable, Hashable, Sendable {
            /// The amount (price) for this order item.
            public var amount: Int?
            /// This currency of this order item.
            public var currency: String?
            /// Human-readable description for this order item.
            public var description: String?
            /// The ID of the associated object for this line item.
            public var parent: String?
            /// The quantity of this order item.
            public var quantity: Int?
            /// The type of this order item.
            public var `type`: String?

            public init(
                amount: Int? = nil,
                currency: String? = nil,
                description: String? = nil,
                parent: String? = nil,
                quantity: Int? = nil,
                `type`: String? = nil
            ) {
                self.amount = amount
                self.currency = currency
                self.description = description
                self.parent = parent
                self.quantity = quantity
                self.`type` = `type`
            }
        }
    }

    public struct ThreeDSecure: Codable, Hashable, Sendable {
        public var addressLine1Check: String?
        public var addressZipCheck: String?
        public var authenticated: Bool?
        public var brand: String?
        public var card: String?
        public var country: String?
        public var customer: String?
        public var cvcCheck: String?
        public var description: String?
        public var dynamicLast4: String?
        public var expMonth: Int?
        public var expYear: Int?
        public var fingerprint: String?
        public var funding: String?
        public var iin: String?
        public var issuer: String?
        public var last4: String?
        public var name: String?
        public var threeDSecure: String?
        public var tokenizationMethod: String?

        public init(
            addressLine1Check: String? = nil,
            addressZipCheck: String? = nil,
            authenticated: Bool? = nil,
            brand: String? = nil,
            card: String? = nil,
            country: String? = nil,
            customer: String? = nil,
            cvcCheck: String? = nil,
            description: String? = nil,
            dynamicLast4: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            iin: String? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            name: String? = nil,
            threeDSecure: String? = nil,
            tokenizationMethod: String? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressZipCheck = addressZipCheck
            self.authenticated = authenticated
            self.brand = brand
            self.card = card
            self.country = country
            self.customer = customer
            self.cvcCheck = cvcCheck
            self.description = description
            self.dynamicLast4 = dynamicLast4
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.iin = iin
            self.issuer = issuer
            self.last4 = last4
            self.name = name
            self.threeDSecure = threeDSecure
            self.tokenizationMethod = tokenizationMethod
        }
    }

    public struct Wechat: Codable, Hashable, Sendable {
        public var prepayId: String?
        public var qrCodeUrl: String?
        public var statementDescriptor: String?

        public init(
            prepayId: String? = nil,
            qrCodeUrl: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.prepayId = prepayId
            self.qrCodeUrl = qrCodeUrl
            self.statementDescriptor = statementDescriptor
        }
    }

    /// The payload `type` selects; `unknown` carries a type this package does not model.
    public indirect enum Details: Hashable, Sendable {
        case achCreditTransfer(AchCreditTransfer)
        case achDebit(AchDebit)
        case acssDebit(AcssDebit)
        case alipay(Alipay)
        case auBecsDebit(AuBecsDebit)
        case bancontact(Bancontact)
        case card(Card)
        case cardPresent(CardPresent)
        case eps(Eps)
        case giropay(Giropay)
        case ideal(Ideal)
        case klarna(Klarna)
        case multibanco(Multibanco)
        case p24(P24)
        case sepaCreditTransfer(SepaCreditTransfer)
        case sepaDebit(SepaDebit)
        case sofort(Sofort)
        case threeDSecure(ThreeDSecure)
        case wechat(Wechat)
        case unknown(type: String)

        public var achCreditTransfer: AchCreditTransfer? {
            if case .achCreditTransfer(let value) = self { return value }
            return nil
        }
        public var achDebit: AchDebit? {
            if case .achDebit(let value) = self { return value }
            return nil
        }
        public var acssDebit: AcssDebit? {
            if case .acssDebit(let value) = self { return value }
            return nil
        }
        public var alipay: Alipay? {
            if case .alipay(let value) = self { return value }
            return nil
        }
        public var auBecsDebit: AuBecsDebit? {
            if case .auBecsDebit(let value) = self { return value }
            return nil
        }
        public var bancontact: Bancontact? {
            if case .bancontact(let value) = self { return value }
            return nil
        }
        public var card: Card? {
            if case .card(let value) = self { return value }
            return nil
        }
        public var cardPresent: CardPresent? {
            if case .cardPresent(let value) = self { return value }
            return nil
        }
        public var eps: Eps? {
            if case .eps(let value) = self { return value }
            return nil
        }
        public var giropay: Giropay? {
            if case .giropay(let value) = self { return value }
            return nil
        }
        public var ideal: Ideal? {
            if case .ideal(let value) = self { return value }
            return nil
        }
        public var klarna: Klarna? {
            if case .klarna(let value) = self { return value }
            return nil
        }
        public var multibanco: Multibanco? {
            if case .multibanco(let value) = self { return value }
            return nil
        }
        public var p24: P24? {
            if case .p24(let value) = self { return value }
            return nil
        }
        public var sepaCreditTransfer: SepaCreditTransfer? {
            if case .sepaCreditTransfer(let value) = self { return value }
            return nil
        }
        public var sepaDebit: SepaDebit? {
            if case .sepaDebit(let value) = self { return value }
            return nil
        }
        public var sofort: Sofort? {
            if case .sofort(let value) = self { return value }
            return nil
        }
        public var threeDSecure: ThreeDSecure? {
            if case .threeDSecure(let value) = self { return value }
            return nil
        }
        public var wechat: Wechat? {
            if case .wechat(let value) = self { return value }
            return nil
        }

        fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
            switch type {
            case "ach_credit_transfer":
                if let value = try container.decodeIfPresent(AchCreditTransfer.self, forKey: .achCreditTransfer) {
                    self = .achCreditTransfer(value)
                } else {
                    self = .unknown(type: type)
                }
            case "ach_debit":
                if let value = try container.decodeIfPresent(AchDebit.self, forKey: .achDebit) {
                    self = .achDebit(value)
                } else {
                    self = .unknown(type: type)
                }
            case "acss_debit":
                if let value = try container.decodeIfPresent(AcssDebit.self, forKey: .acssDebit) {
                    self = .acssDebit(value)
                } else {
                    self = .unknown(type: type)
                }
            case "alipay":
                if let value = try container.decodeIfPresent(Alipay.self, forKey: .alipay) {
                    self = .alipay(value)
                } else {
                    self = .unknown(type: type)
                }
            case "au_becs_debit":
                if let value = try container.decodeIfPresent(AuBecsDebit.self, forKey: .auBecsDebit) {
                    self = .auBecsDebit(value)
                } else {
                    self = .unknown(type: type)
                }
            case "bancontact":
                if let value = try container.decodeIfPresent(Bancontact.self, forKey: .bancontact) {
                    self = .bancontact(value)
                } else {
                    self = .unknown(type: type)
                }
            case "card":
                if let value = try container.decodeIfPresent(Card.self, forKey: .card) { self = .card(value) } else { self = .unknown(type: type) }
            case "card_present":
                if let value = try container.decodeIfPresent(CardPresent.self, forKey: .cardPresent) {
                    self = .cardPresent(value)
                } else {
                    self = .unknown(type: type)
                }
            case "eps":
                if let value = try container.decodeIfPresent(Eps.self, forKey: .eps) { self = .eps(value) } else { self = .unknown(type: type) }
            case "giropay":
                if let value = try container.decodeIfPresent(Giropay.self, forKey: .giropay) {
                    self = .giropay(value)
                } else {
                    self = .unknown(type: type)
                }
            case "ideal":
                if let value = try container.decodeIfPresent(Ideal.self, forKey: .ideal) { self = .ideal(value) } else { self = .unknown(type: type) }
            case "klarna":
                if let value = try container.decodeIfPresent(Klarna.self, forKey: .klarna) {
                    self = .klarna(value)
                } else {
                    self = .unknown(type: type)
                }
            case "multibanco":
                if let value = try container.decodeIfPresent(Multibanco.self, forKey: .multibanco) {
                    self = .multibanco(value)
                } else {
                    self = .unknown(type: type)
                }
            case "p24":
                if let value = try container.decodeIfPresent(P24.self, forKey: .p24) { self = .p24(value) } else { self = .unknown(type: type) }
            case "sepa_credit_transfer":
                if let value = try container.decodeIfPresent(SepaCreditTransfer.self, forKey: .sepaCreditTransfer) {
                    self = .sepaCreditTransfer(value)
                } else {
                    self = .unknown(type: type)
                }
            case "sepa_debit":
                if let value = try container.decodeIfPresent(SepaDebit.self, forKey: .sepaDebit) {
                    self = .sepaDebit(value)
                } else {
                    self = .unknown(type: type)
                }
            case "sofort":
                if let value = try container.decodeIfPresent(Sofort.self, forKey: .sofort) {
                    self = .sofort(value)
                } else {
                    self = .unknown(type: type)
                }
            case "three_d_secure":
                if let value = try container.decodeIfPresent(ThreeDSecure.self, forKey: .threeDSecure) {
                    self = .threeDSecure(value)
                } else {
                    self = .unknown(type: type)
                }
            case "wechat":
                if let value = try container.decodeIfPresent(Wechat.self, forKey: .wechat) {
                    self = .wechat(value)
                } else {
                    self = .unknown(type: type)
                }
            default: self = .unknown(type: type)
            }
        }

        fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
            switch self {
            case .achCreditTransfer(let value): try container.encode(value, forKey: .achCreditTransfer)
            case .achDebit(let value): try container.encode(value, forKey: .achDebit)
            case .acssDebit(let value): try container.encode(value, forKey: .acssDebit)
            case .alipay(let value): try container.encode(value, forKey: .alipay)
            case .auBecsDebit(let value): try container.encode(value, forKey: .auBecsDebit)
            case .bancontact(let value): try container.encode(value, forKey: .bancontact)
            case .card(let value): try container.encode(value, forKey: .card)
            case .cardPresent(let value): try container.encode(value, forKey: .cardPresent)
            case .eps(let value): try container.encode(value, forKey: .eps)
            case .giropay(let value): try container.encode(value, forKey: .giropay)
            case .ideal(let value): try container.encode(value, forKey: .ideal)
            case .klarna(let value): try container.encode(value, forKey: .klarna)
            case .multibanco(let value): try container.encode(value, forKey: .multibanco)
            case .p24(let value): try container.encode(value, forKey: .p24)
            case .sepaCreditTransfer(let value): try container.encode(value, forKey: .sepaCreditTransfer)
            case .sepaDebit(let value): try container.encode(value, forKey: .sepaDebit)
            case .sofort(let value): try container.encode(value, forKey: .sofort)
            case .threeDSecure(let value): try container.encode(value, forKey: .threeDSecure)
            case .wechat(let value): try container.encode(value, forKey: .wechat)
            default: break
            }
        }
    }
}

extension Stripe.Ref.Source: Stripe.ResourceReference {
    public typealias Model = StripePaymentMethods.Source
}
