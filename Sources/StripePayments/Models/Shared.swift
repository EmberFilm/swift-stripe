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

// payment_method_details_ach_credit_transfer
extension Stripe.Shared {
    public struct AchCreditTransfer: Codable, Hashable, Sendable {
        /// Account number to transfer funds to.
        public var accountNumber: String?
        /// Name of the bank associated with the routing number.
        public var bankName: String?
        /// Routing transit number for the bank account to transfer funds to.
        public var routingNumber: String?
        /// SWIFT code of the bank associated with the routing number.
        public var swiftCode: String?

        public init(
            accountNumber: String? = nil,
            bankName: String? = nil,
            routingNumber: String? = nil,
            swiftCode: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.bankName = bankName
            self.routingNumber = routingNumber
            self.swiftCode = swiftCode
        }
    }
}

// payment_method_details_ach_debit
extension Stripe.Shared {
    public struct AchDebit: Codable, Hashable, Sendable {
        /// Type of entity that holds the account.
        public var accountHolderType: AccountHolderType?
        /// Name of the bank associated with the bank account.
        public var bankName: String?
        /// Two-letter ISO code representing the country the bank account is located in.
        public var country: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// Routing transit number of the bank account.
        public var routingNumber: String?

        public init(
            accountHolderType: AccountHolderType? = nil,
            bankName: String? = nil,
            country: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.bankName = bankName
            self.country = country
            self.fingerprint = fingerprint
            self.last4 = last4
            self.routingNumber = routingNumber
        }

        /// Type of entity that holds the account.
        public enum AccountHolderType: String, Codable, Hashable, Sendable {
            case company
            case individual
        }
    }
}

// payment_method_details_card_wallet_apple_pay
extension Stripe.Shared {
    public struct ApplePay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_intent_next_action_blik_authorize
extension Stripe.Shared {
    public struct BlikAuthorize: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payments_primitives_payment_records_resource_payment_method_amazon_pay_details_resource_funding_resource_funding_card
extension Stripe.Shared {
    public struct Card: Codable, Hashable, Sendable {
        /// Card brand.
        public var brand: String?
        /// Two-letter ISO code representing the country of the card.
        public var country: String?
        /// Two-digit number representing the card's expiration month.
        public var expMonth: Int?
        /// Four-digit number representing the card's expiration year.
        public var expYear: Int?
        /// Card funding type.
        public var funding: String?
        /// The last four digits of the card.
        public var last4: String?

        public init(
            brand: String? = nil,
            country: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            funding: String? = nil,
            last4: String? = nil
        ) {
            self.brand = brand
            self.country = country
            self.expMonth = expMonth
            self.expYear = expYear
            self.funding = funding
            self.last4 = last4
        }
    }
}

// payment_intent_next_action_cashapp_handle_redirect_or_display_qr_code
extension Stripe.Shared {
    public struct CashappHandleRedirectOrDisplayQrCode: Codable, Hashable, Sendable {
        /// The URL to the hosted Cash App Pay instructions page, which allows customers to view the QR code, and supports QR.
        public var hostedInstructionsUrl: String?
        /// The url for mobile redirect based auth.
        public var mobileAuthUrl: String?
        public var qrCode: Stripe.Shared.QrCode?

        public init(
            hostedInstructionsUrl: String? = nil,
            mobileAuthUrl: String? = nil,
            qrCode: Stripe.Shared.QrCode? = nil
        ) {
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.mobileAuthUrl = mobileAuthUrl
            self.qrCode = qrCode
        }
    }
}

// payment_method_details_crypto
extension Stripe.Shared {
    public struct Crypto: Codable, Hashable, Sendable {
        /// The wallet address of the customer.
        public var buyerAddress: String?
        /// The blockchain network that the transaction was sent on.
        public var network: Network?
        /// The token currency that the transaction was sent with.
        public var tokenCurrency: TokenCurrency?
        /// The blockchain transaction hash of the crypto payment.
        public var transactionHash: String?

        public init(
            buyerAddress: String? = nil,
            network: Network? = nil,
            tokenCurrency: TokenCurrency? = nil,
            transactionHash: String? = nil
        ) {
            self.buyerAddress = buyerAddress
            self.network = network
            self.tokenCurrency = tokenCurrency
            self.transactionHash = transactionHash
        }

        /// The blockchain network that the transaction was sent on.
        public enum Network: String, Codable, Hashable, Sendable {
            case base
            case ethereum
            case polygon
            case solana
            case sui
            case tempo
            case tron
        }

        /// The token currency that the transaction was sent with.
        public enum TokenCurrency: String, Codable, Hashable, Sendable {
            case ousd
            case phantomCash = "phantom_cash"
            case usdc
            case usdg
            case usdp
            case usdsui
            case usdt
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_custom_details
extension Stripe.Shared {
    /// Custom Payment Methods represent Payment Method types not modeled directly in the Stripe API.
    public struct Custom: Codable, Hashable, Sendable {
        /// Display name for the custom (user-defined) payment method type used to make this payment.
        public var displayName: String?
        /// The custom payment method type associated with this payment.
        public var `type`: String?

        public init(
            displayName: String? = nil,
            `type`: String? = nil
        ) {
            self.displayName = displayName
            self.`type` = `type`
        }
    }
}

// payment_method_details_fpx
extension Stripe.Shared {
    public struct Fpx: Codable, Hashable, Sendable {
        /// Account holder type, if provided.
        public var accountHolderType: AccountHolderType?
        /// The customer's bank.
        public var bank: Bank?
        /// Unique transaction id generated by FPX for every request from the merchant.
        public var transactionId: String?

        public init(
            accountHolderType: AccountHolderType? = nil,
            bank: Bank? = nil,
            transactionId: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.bank = bank
            self.transactionId = transactionId
        }

        /// Account holder type, if provided.
        public enum AccountHolderType: String, Codable, Hashable, Sendable {
            case company
            case individual
        }

        /// The customer's bank.
        public enum Bank: String, Codable, Hashable, Sendable {
            case affinBank = "affin_bank"
            case agrobank
            case allianceBank = "alliance_bank"
            case ambank
            case bankIslam = "bank_islam"
            case bankMuamalat = "bank_muamalat"
            case bankOfChina = "bank_of_china"
            case bankRakyat = "bank_rakyat"
            case bnpParibas = "bnp_paribas"
            case bsn
            case cimb
            case citibank
            case deutscheBank = "deutsche_bank"
            case hongLeongBank = "hong_leong_bank"
            case hsbc
            case kfh
            case maybank2e
            case maybank2u
            case mbsbBank = "mbsb_bank"
            case ocbc
            case pbEnterprise = "pb_enterprise"
            case publicBank = "public_bank"
            case rhb
            case standardChartered = "standard_chartered"
            case uob
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_amazon_pay_details_resource_funding
extension Stripe.Shared {
    public struct Funding: Codable, Hashable, Sendable {
        public var card: Stripe.Shared.Card?
        /// funding type of the underlying payment method.
        public var `type`: String?

        public init(
            card: Stripe.Shared.Card? = nil,
            `type`: String? = nil
        ) {
            self.card = card
            self.`type` = `type`
        }
    }
}

// payment_method_details_card_wallet_google_pay
extension Stripe.Shared {
    public struct GooglePay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_details_grabpay
extension Stripe.Shared {
    public struct Grabpay: Codable, Hashable, Sendable {
        /// Unique transaction id generated by GrabPay.
        public var transactionId: String?

        public init(
            transactionId: String? = nil
        ) {
            self.transactionId = transactionId
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_alma_details_resource_installments
extension Stripe.Shared {
    public struct Installments: Codable, Hashable, Sendable {
        /// The number of installments.
        public var count: Int?

        public init(
            count: Int? = nil
        ) {
            self.count = count
        }
    }
}

// payment_method_details_interac_present
extension Stripe.Shared {
    public struct InteracPresent: Codable, Hashable, Sendable {
        /// Card brand.
        public var brand: String?
        /// The cardholder name as read from the card, in ISO 7813 format.
        public var cardholderName: String?
        /// Two-letter ISO code representing the country of the card.
        public var country: String?
        /// A high-level description of the type of cards issued in this range.
        public var description: String?
        /// Authorization response cryptogram.
        public var emvAuthData: String?
        /// Two-digit number representing the card's expiration month.
        public var expMonth: Int?
        /// Four-digit number representing the card's expiration year.
        public var expYear: Int?
        /// Uniquely identifies this particular card number.
        public var fingerprint: String?
        /// Card funding type.
        public var funding: String?
        /// ID of a card PaymentMethod generated from the card_present PaymentMethod that may be attached to a Customer for.
        public var generatedCard: String?
        /// Issuer identification number of the card.
        public var iin: String?
        /// The name of the card's issuing bank.
        public var issuer: String?
        /// The last four digits of the card.
        public var last4: String?
        /// ID of the location that this transaction's reader is assigned to.
        public var location: String?
        /// Identifies which network this charge was processed on.
        public var network: String?
        /// This is used by the financial networks to identify a transaction.
        public var networkTransactionId: String?
        /// The languages that the issuing bank recommends using for localizing any customer-facing text, as read from the card.
        public var preferredLocales: [String]?
        /// How card details were read in this transaction.
        public var readMethod: ReadMethod?
        /// ID of the reader this transaction was made on.
        public var reader: String?
        /// A collection of fields required to be displayed on receipts.
        public var receipt: Stripe.Shared.PaymentMethodDetailsInteracPresentReceipt?

        public init(
            brand: String? = nil,
            cardholderName: String? = nil,
            country: String? = nil,
            description: String? = nil,
            emvAuthData: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            generatedCard: String? = nil,
            iin: String? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            location: String? = nil,
            network: String? = nil,
            networkTransactionId: String? = nil,
            preferredLocales: [String]? = nil,
            readMethod: ReadMethod? = nil,
            reader: String? = nil,
            receipt: Stripe.Shared.PaymentMethodDetailsInteracPresentReceipt? = nil
        ) {
            self.brand = brand
            self.cardholderName = cardholderName
            self.country = country
            self.description = description
            self.emvAuthData = emvAuthData
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.generatedCard = generatedCard
            self.iin = iin
            self.issuer = issuer
            self.last4 = last4
            self.location = location
            self.network = network
            self.networkTransactionId = networkTransactionId
            self.preferredLocales = preferredLocales
            self.readMethod = readMethod
            self.reader = reader
            self.receipt = receipt
        }

        /// How card details were read in this transaction.
        public enum ReadMethod: String, Codable, Hashable, Sendable {
            case contactEmv = "contact_emv"
            case contactlessEmv = "contactless_emv"
            case contactlessMagstripeMode = "contactless_magstripe_mode"
            case magneticStripeFallback = "magnetic_stripe_fallback"
            case magneticStripeTrack2 = "magnetic_stripe_track2"
        }
    }
}

// payment_method_details_kr_card
extension Stripe.Shared {
    public struct KrCard: Codable, Hashable, Sendable {
        /// The local credit or debit card brand.
        public var brand: Brand?
        /// A unique identifier for the buyer as determined by the local payment processor.
        public var buyerId: String?
        /// The last four digits of the card.
        public var last4: String?
        /// The Korean Card transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            brand: Brand? = nil,
            buyerId: String? = nil,
            last4: String? = nil,
            transactionId: String? = nil
        ) {
            self.brand = brand
            self.buyerId = buyerId
            self.last4 = last4
            self.transactionId = transactionId
        }

        /// The local credit or debit card brand.
        public enum Brand: String, Codable, Hashable, Sendable {
            case bc
            case citi
            case hana
            case hyundai
            case jeju
            case jeonbuk
            case kakaobank
            case kbank
            case kdbbank
            case kookmin
            case kwangju
            case lotte
            case mg
            case nh
            case post
            case samsung
            case savingsbank
            case shinhan
            case shinhyup
            case suhyup
            case tossbank
            case woori
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_wallet_resource_link
extension Stripe.Shared {
    public struct Link: Codable, Hashable, Sendable {
        public init() {}
    }
}

// linked_account_options_common
extension Stripe.Shared {
    public struct LinkedAccountOptionsCommon: Codable, Hashable, Sendable {
        public var filters: Stripe.Shared.PaymentFlowsPrivatePaymentMethodsFinancialConnectionsCommonLinkedAccountOptionsFilters?
        /// The list of permissions to request.
        public var permissions: [Permissions]?
        /// Data features requested to be retrieved upon account creation.
        public var prefetch: [Prefetch]?
        /// For webview integrations only.
        public var returnUrl: String?

        public init(
            filters: Stripe.Shared.PaymentFlowsPrivatePaymentMethodsFinancialConnectionsCommonLinkedAccountOptionsFilters? = nil,
            permissions: [Permissions]? = nil,
            prefetch: [Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }

        public enum Permissions: String, Codable, Hashable, Sendable {
            case balances
            case ownership
            case paymentMethod = "payment_method"
            case transactions
        }

        public enum Prefetch: String, Codable, Hashable, Sendable {
            case balances
            case ownership
            case transactions
        }
    }
}

// payment_method_details_payment_record_momo
extension Stripe.Shared {
    public struct Momo: Codable, Hashable, Sendable {
        /// Uniquely identifies this particular MoMo account.
        public var fingerprint: String?
        /// ID of the multi-use Mandate created by, or used to make, this MoMo payment.
        public var mandate: String?

        public init(
            fingerprint: String? = nil,
            mandate: String? = nil
        ) {
            self.fingerprint = fingerprint
            self.mandate = mandate
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_network_token
extension Stripe.Shared {
    public struct NetworkToken: Codable, Hashable, Sendable {
        /// Indicates if Stripe used a network token, either user provided or Stripe managed when processing the transaction.
        public var used: Bool?

        public init(
            used: Bool? = nil
        ) {
            self.used = used
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_klarna_details_resource_payer_details
extension Stripe.Shared {
    public struct PayerDetails: Codable, Hashable, Sendable {
        /// The payer's address.
        public var address:
            Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKlarnaDetailsResourcePayerDetailsResourcePayerDetailsAddress?

        public init(
            address: Stripe.Shared
                .PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKlarnaDetailsResourcePayerDetailsResourcePayerDetailsAddress? = nil
        ) {
            self.address = address
        }
    }
}

// payment_flows_private_payment_methods_financial_connections_common_linked_account_options_filters
extension Stripe.Shared {
    public struct PaymentFlowsPrivatePaymentMethodsFinancialConnectionsCommonLinkedAccountOptionsFilters: Codable, Hashable, Sendable {
        /// The account subcategories to use to filter for possible accounts to link.
        public var accountSubcategories: [AccountSubcategories]?

        public init(
            accountSubcategories: [AccountSubcategories]? = nil
        ) {
            self.accountSubcategories = accountSubcategories
        }

        public enum AccountSubcategories: String, Codable, Hashable, Sendable {
            case checking
            case savings
        }
    }
}

// payment_intent_next_action_upiqr_code
extension Stripe.Shared {
    public struct PaymentIntentNextActionUpiqrCode: Codable, Hashable, Sendable {
        /// The date (unix timestamp) when the QR code expires.
        public var expiresAt: Date?
        /// The image_url_png string used to render QR code.
        public var imageUrlPng: String?
        /// The image_url_svg string used to render QR code.
        public var imageUrlSvg: String?

        public init(
            expiresAt: Date? = nil,
            imageUrlPng: String? = nil,
            imageUrlSvg: String? = nil
        ) {
            self.expiresAt = expiresAt
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
        }
    }
}

// payment_method_details_card_installments_plan
extension Stripe.Shared {
    public struct PaymentMethodDetailsCardInstallmentsPlan: Codable, Hashable, Sendable {
        /// For `fixed_count` installment plans, this is the number of installment payments your customer will make to their.
        public var count: Int?
        /// For `fixed_count` installment plans, this is the interval between installment payments your customer will make to.
        public var interval: String?
        /// Type of installment plan, one of `fixed_count`, `bonus`, or `revolving`.
        public var `type`: Type?

        public init(
            count: Int? = nil,
            interval: String? = nil,
            `type`: Type? = nil
        ) {
            self.count = count
            self.interval = interval
            self.`type` = `type`
        }

        /// Type of installment plan, one of `fixed_count`, `bonus`, or `revolving`.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case bonus
            case fixedCount = "fixed_count"
            case revolving
        }
    }
}

// payment_method_details_customer_balance
extension Stripe.Shared {
    public struct PaymentMethodDetailsCustomerBalance: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_details_interac_present_receipt
extension Stripe.Shared {
    public struct PaymentMethodDetailsInteracPresentReceipt: Codable, Hashable, Sendable {
        /// The type of account being debited or credited.
        public var accountType: AccountType?
        /// The Application Cryptogram, a unique value generated by the card to authenticate the transaction with issuers.
        public var applicationCryptogram: String?
        /// The Application Identifier (AID) on the card used to determine which networks are eligible to process the transaction.
        public var applicationPreferredName: String?
        /// Identifier for this transaction.
        public var authorizationCode: String?
        /// EMV tag 8A.
        public var authorizationResponseCode: String?
        /// Describes the method used by the cardholder to verify ownership of the card.
        public var cardholderVerificationMethod: String?
        /// Similar to the application_preferred_name, identifying the applications (AIDs) available on the card.
        public var dedicatedFileName: String?
        /// A 5-byte string that records the checks and validations that occur between the card and the terminal.
        public var terminalVerificationResults: String?
        /// An indication of which steps were completed during the card read process.
        public var transactionStatusInformation: String?

        public init(
            accountType: AccountType? = nil,
            applicationCryptogram: String? = nil,
            applicationPreferredName: String? = nil,
            authorizationCode: String? = nil,
            authorizationResponseCode: String? = nil,
            cardholderVerificationMethod: String? = nil,
            dedicatedFileName: String? = nil,
            terminalVerificationResults: String? = nil,
            transactionStatusInformation: String? = nil
        ) {
            self.accountType = accountType
            self.applicationCryptogram = applicationCryptogram
            self.applicationPreferredName = applicationPreferredName
            self.authorizationCode = authorizationCode
            self.authorizationResponseCode = authorizationResponseCode
            self.cardholderVerificationMethod = cardholderVerificationMethod
            self.dedicatedFileName = dedicatedFileName
            self.terminalVerificationResults = terminalVerificationResults
            self.transactionStatusInformation = transactionStatusInformation
        }

        /// The type of account being debited or credited.
        public enum AccountType: String, Codable, Hashable, Sendable {
            case checking
            case savings
            case unknown
        }
    }
}

// payment_method_details_payment_record_acss_debit
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordAcssDebit: Codable, Hashable, Sendable {
        /// Name of the bank associated with the bank account.
        public var bankName: String?
        /// Estimated date to debit the customer's bank account.
        public var expectedDebitDate: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Institution number of the bank account.
        public var institutionNumber: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// ID of the mandate used to make this payment.
        public var mandate: String?
        /// Transit number of the bank account.
        public var transitNumber: String?

        public init(
            bankName: String? = nil,
            expectedDebitDate: String? = nil,
            fingerprint: String? = nil,
            institutionNumber: String? = nil,
            last4: String? = nil,
            mandate: String? = nil,
            transitNumber: String? = nil
        ) {
            self.bankName = bankName
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.institutionNumber = institutionNumber
            self.last4 = last4
            self.mandate = mandate
            self.transitNumber = transitNumber
        }
    }
}

// payment_method_details_payment_record_affirm
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordAffirm: Codable, Hashable, Sendable {
        /// ID of the location that this reader is assigned to.
        public var location: String?
        /// ID of the reader this transaction was made on.
        public var reader: String?
        /// The Affirm transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            location: String? = nil,
            reader: String? = nil,
            transactionId: String? = nil
        ) {
            self.location = location
            self.reader = reader
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_afterpay_clearpay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordAfterpayClearpay: Codable, Hashable, Sendable {
        /// The Afterpay order ID associated with this payment intent.
        public var orderId: String?
        /// Order identifier shown to the merchant in Afterpay's online portal.
        public var reference: String?

        public init(
            orderId: String? = nil,
            reference: String? = nil
        ) {
            self.orderId = orderId
            self.reference = reference
        }
    }
}

// payment_method_details_payment_record_alipay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordAlipay: Codable, Hashable, Sendable {
        /// Uniquely identifies this particular Alipay account.
        public var buyerId: String?
        /// Uniquely identifies this particular Alipay account.
        public var fingerprint: String?
        /// Transaction ID of this particular Alipay transaction.
        public var transactionId: String?

        public init(
            buyerId: String? = nil,
            fingerprint: String? = nil,
            transactionId: String? = nil
        ) {
            self.buyerId = buyerId
            self.fingerprint = fingerprint
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_alma
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordAlma: Codable, Hashable, Sendable {
        public var installments: Stripe.Shared.Installments?
        /// The Alma transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            installments: Stripe.Shared.Installments? = nil,
            transactionId: String? = nil
        ) {
            self.installments = installments
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_amazon_pay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordAmazonPay: Codable, Hashable, Sendable {
        public var funding: Stripe.Shared.Funding?
        /// The Amazon Pay transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            funding: Stripe.Shared.Funding? = nil,
            transactionId: String? = nil
        ) {
            self.funding = funding
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_au_becs_debit
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordAuBecsDebit: Codable, Hashable, Sendable {
        /// Bank-State-Branch number of the bank account.
        public var bsbNumber: String?
        /// Estimated date to debit the customer's bank account.
        public var expectedDebitDate: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// ID of the mandate used to make this payment.
        public var mandate: String?

        public init(
            bsbNumber: String? = nil,
            expectedDebitDate: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandate: String? = nil
        ) {
            self.bsbNumber = bsbNumber
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandate = mandate
        }
    }
}

// payment_method_details_payment_record_bacs_debit
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordBacsDebit: Codable, Hashable, Sendable {
        /// Estimated date to debit the customer's bank account.
        public var expectedDebitDate: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// ID of the mandate used to make this payment.
        public var mandate: String?
        /// Sort code of the bank account.
        public var sortCode: String?

        public init(
            expectedDebitDate: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandate: String? = nil,
            sortCode: String? = nil
        ) {
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandate = mandate
            self.sortCode = sortCode
        }
    }
}

// payment_method_details_payment_record_bancontact
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordBancontact: Codable, Hashable, Sendable {
        /// Bank code of bank associated with the bank account.
        public var bankCode: String?
        /// Name of the bank associated with the bank account.
        public var bankName: String?
        /// Bank Identifier Code of the bank associated with the bank account.
        public var bic: String?
        /// The ID of the SEPA Direct Debit PaymentMethod which was generated by this Charge.
        @Expandable<Stripe.Ref.PaymentMethod> public var generatedSepaDebit: String?
        /// The mandate for the SEPA Direct Debit PaymentMethod which was generated by this Charge.
        @Expandable<Stripe.Ref.Mandate> public var generatedSepaDebitMandate: String?
        /// Last four characters of the IBAN.
        public var ibanLast4: String?
        /// Preferred language of the Bancontact authorization page that the customer is redirected to.
        public var preferredLanguage: PreferredLanguage?
        /// Owner's verified full name.
        public var verifiedName: String?

        public init(
            bankCode: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            generatedSepaDebit: String? = nil,
            generatedSepaDebitMandate: String? = nil,
            ibanLast4: String? = nil,
            preferredLanguage: PreferredLanguage? = nil,
            verifiedName: String? = nil
        ) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self._generatedSepaDebit = Expandable(id: generatedSepaDebit)
            self._generatedSepaDebitMandate = Expandable(id: generatedSepaDebitMandate)
            self.ibanLast4 = ibanLast4
            self.preferredLanguage = preferredLanguage
            self.verifiedName = verifiedName
        }

        /// Preferred language of the Bancontact authorization page that the customer is redirected to.
        public enum PreferredLanguage: String, Codable, Hashable, Sendable {
            case de
            case en
            case fr
            case nl
        }
    }
}

// payment_method_details_payment_record_billie
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordBillie: Codable, Hashable, Sendable {
        /// The Billie transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            transactionId: String? = nil
        ) {
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_bizum
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordBizum: Codable, Hashable, Sendable {
        /// A unique identifier for the buyer as determined by the local payment processor.
        public var buyerId: String?
        /// The Bizum transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            buyerId: String? = nil,
            transactionId: String? = nil
        ) {
            self.buyerId = buyerId
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_blik
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordBlik: Codable, Hashable, Sendable {
        /// A unique and immutable identifier assigned by BLIK to every buyer.
        public var buyerId: String?

        public init(
            buyerId: String? = nil
        ) {
            self.buyerId = buyerId
        }
    }
}

// payment_method_details_payment_record_boleto
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordBoleto: Codable, Hashable, Sendable {
        /// The tax ID of the customer (CPF for individuals consumers or CNPJ for businesses consumers).
        public var taxId: String?

        public init(
            taxId: String? = nil
        ) {
            self.taxId = taxId
        }
    }
}

// payment_method_details_payment_record_cashapp
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordCashapp: Codable, Hashable, Sendable {
        /// A unique and immutable identifier assigned by Cash App to every buyer.
        public var buyerId: String?
        /// A public identifier for buyers using Cash App.
        public var cashtag: String?
        /// A unique and immutable identifier of payments assigned by Cash App.
        public var transactionId: String?

        public init(
            buyerId: String? = nil,
            cashtag: String? = nil,
            transactionId: String? = nil
        ) {
            self.buyerId = buyerId
            self.cashtag = cashtag
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_eps
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordEps: Codable, Hashable, Sendable {
        /// The customer's bank.
        public var bank: Bank?
        /// Owner's verified full name.
        public var verifiedName: String?

        public init(
            bank: Bank? = nil,
            verifiedName: String? = nil
        ) {
            self.bank = bank
            self.verifiedName = verifiedName
        }

        /// The customer's bank.
        public enum Bank: String, Codable, Hashable, Sendable {
            case arzteUndApothekerBank = "arzte_und_apotheker_bank"
            case austrianAnadiBankAg = "austrian_anadi_bank_ag"
            case bankAustria = "bank_austria"
            case bankhausCarlSpangler = "bankhaus_carl_spangler"
            case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
            case bawagPskAg = "bawag_psk_ag"
            case bksBankAg = "bks_bank_ag"
            case brullKallmusBankAg = "brull_kallmus_bank_ag"
            case btvVierLanderBank = "btv_vier_lander_bank"
            case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
            case deutscheBankAg = "deutsche_bank_ag"
            case dolomitenbank
            case easybankAg = "easybank_ag"
            case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
            case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
            case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
            case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
            case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
            case hypoTirolBankAg = "hypo_tirol_bank_ag"
            case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
            case marchfelderBank = "marchfelder_bank"
            case oberbankAg = "oberbank_ag"
            case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
            case schoellerbankAg = "schoellerbank_ag"
            case spardaBankWien = "sparda_bank_wien"
            case volksbankGruppe = "volksbank_gruppe"
            case volkskreditbankAg = "volkskreditbank_ag"
            case vrBankBraunau = "vr_bank_braunau"
        }
    }
}

// payment_method_details_payment_record_giropay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordGiropay: Codable, Hashable, Sendable {
        /// Bank code of bank associated with the bank account.
        public var bankCode: String?
        /// Name of the bank associated with the bank account.
        public var bankName: String?
        /// Bank Identifier Code of the bank associated with the bank account.
        public var bic: String?
        /// Owner's verified full name.
        public var verifiedName: String?

        public init(
            bankCode: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            verifiedName: String? = nil
        ) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self.verifiedName = verifiedName
        }
    }
}

// payment_method_details_payment_record_ideal
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordIdeal: Codable, Hashable, Sendable {
        /// The customer's bank.
        public var bank: Bank?
        /// The Bank Identifier Code of the customer's bank.
        public var bic: Bic?
        /// The ID of the SEPA Direct Debit PaymentMethod which was generated by this Charge.
        @Expandable<Stripe.Ref.PaymentMethod> public var generatedSepaDebit: String?
        /// The mandate for the SEPA Direct Debit PaymentMethod which was generated by this Charge.
        @Expandable<Stripe.Ref.Mandate> public var generatedSepaDebitMandate: String?
        /// Last four characters of the IBAN.
        public var ibanLast4: String?
        /// Unique transaction ID generated by iDEAL.
        public var transactionId: String?
        /// Owner's verified full name.
        public var verifiedName: String?

        public init(
            bank: Bank? = nil,
            bic: Bic? = nil,
            generatedSepaDebit: String? = nil,
            generatedSepaDebitMandate: String? = nil,
            ibanLast4: String? = nil,
            transactionId: String? = nil,
            verifiedName: String? = nil
        ) {
            self.bank = bank
            self.bic = bic
            self._generatedSepaDebit = Expandable(id: generatedSepaDebit)
            self._generatedSepaDebitMandate = Expandable(id: generatedSepaDebitMandate)
            self.ibanLast4 = ibanLast4
            self.transactionId = transactionId
            self.verifiedName = verifiedName
        }

        /// The customer's bank.
        public enum Bank: String, Codable, Hashable, Sendable {
            case abnAmro = "abn_amro"
            case adyen
            case asnBank = "asn_bank"
            case bunq
            case buut
            case finom
            case handelsbanken
            case ing
            case knab
            case mollie
            case moneyou
            case n26
            case nn
            case rabobank
            case regiobank
            case revolut
            case snsBank = "sns_bank"
            case triodosBank = "triodos_bank"
            case vanLanschot = "van_lanschot"
            case yoursafe
        }

        /// The Bank Identifier Code of the customer's bank.
        public enum Bic: String, Codable, Hashable, Sendable {
            case ABNANL2A
            case ADYBNL2A
            case ASNBNL21
            case BITSNL2A
            case BUNQNL2A
            case BUUTNL2A
            case FNOMNL22
            case FVLBNL22
            case HANDNL2A
            case INGBNL2A
            case KNABNL2H
            case MLLENL2A
            case MOYONL21
            case NNBANL2G
            case NTSBDEB1
            case RABONL2U
            case RBRBNL21
            case REVOIE23
            case REVOLT21
            case SNSBNL2A
            case TRIONL2U
        }
    }
}

// payment_method_details_payment_record_kakao_pay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordKakaoPay: Codable, Hashable, Sendable {
        /// A unique identifier for the buyer as determined by the local payment processor.
        public var buyerId: String?
        /// The Kakao Pay transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            buyerId: String? = nil,
            transactionId: String? = nil
        ) {
            self.buyerId = buyerId
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_klarna
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordKlarna: Codable, Hashable, Sendable {
        /// ID of the location that this transaction's reader is assigned to.
        public var location: String?
        /// The payer details for this transaction.
        public var payerDetails: Stripe.Shared.PayerDetails?
        /// The Klarna payment method used for this transaction.
        public var paymentMethodCategory: String?
        /// Preferred language of the Klarna authorization page that the customer is redirected to.
        public var preferredLocale: String?
        /// ID of the reader this transaction was made on.
        public var reader: String?

        public init(
            location: String? = nil,
            payerDetails: Stripe.Shared.PayerDetails? = nil,
            paymentMethodCategory: String? = nil,
            preferredLocale: String? = nil,
            reader: String? = nil
        ) {
            self.location = location
            self.payerDetails = payerDetails
            self.paymentMethodCategory = paymentMethodCategory
            self.preferredLocale = preferredLocale
            self.reader = reader
        }
    }
}

// payment_method_details_payment_record_konbini
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordKonbini: Codable, Hashable, Sendable {
        /// If the payment succeeded, this contains the details of the convenience store where the payment was completed.
        public var store: Stripe.Shared.Store?

        public init(
            store: Stripe.Shared.Store? = nil
        ) {
            self.store = store
        }
    }
}

// payment_method_details_payment_record_link
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordLink: Codable, Hashable, Sendable {
        /// Two-letter ISO code representing the funding source country beneath the Link payment.
        public var country: String?
        /// The funding source group code applied to this Link payment at confirmation time.
        public var fundingSourceGroup: String?

        public init(
            country: String? = nil,
            fundingSourceGroup: String? = nil
        ) {
            self.country = country
            self.fundingSourceGroup = fundingSourceGroup
        }
    }
}

// payment_method_details_payment_record_mb_way
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordMbWay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_details_payment_record_mobilepay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordMobilepay: Codable, Hashable, Sendable {
        /// Internal card details.
        public var card: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodMobilepayDetailsResourceCard?

        public init(
            card: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodMobilepayDetailsResourceCard? = nil
        ) {
            self.card = card
        }
    }
}

// payment_method_details_payment_record_multibanco
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordMultibanco: Codable, Hashable, Sendable {
        /// Entity number associated with this Multibanco payment.
        public var entity: String?
        /// Reference number associated with this Multibanco payment.
        public var reference: String?

        public init(
            entity: String? = nil,
            reference: String? = nil
        ) {
            self.entity = entity
            self.reference = reference
        }
    }
}

// payment_method_details_payment_record_naver_pay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordNaverPay: Codable, Hashable, Sendable {
        /// A unique identifier for the buyer as determined by the local payment processor.
        public var buyerId: String?
        /// The Naver Pay transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            buyerId: String? = nil,
            transactionId: String? = nil
        ) {
            self.buyerId = buyerId
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_nz_bank_account
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordNzBankAccount: Codable, Hashable, Sendable {
        /// The name on the bank account.
        public var accountHolderName: String?
        /// The numeric code for the bank account's bank.
        public var bankCode: String?
        /// The name of the bank.
        public var bankName: String?
        /// The numeric code for the bank account's bank branch.
        public var branchCode: String?
        /// Estimated date to debit the customer's bank account.
        public var expectedDebitDate: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// The suffix of the bank account number.
        public var suffix: String?

        public init(
            accountHolderName: String? = nil,
            bankCode: String? = nil,
            bankName: String? = nil,
            branchCode: String? = nil,
            expectedDebitDate: String? = nil,
            last4: String? = nil,
            suffix: String? = nil
        ) {
            self.accountHolderName = accountHolderName
            self.bankCode = bankCode
            self.bankName = bankName
            self.branchCode = branchCode
            self.expectedDebitDate = expectedDebitDate
            self.last4 = last4
            self.suffix = suffix
        }
    }
}

// payment_method_details_payment_record_oxxo
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordOxxo: Codable, Hashable, Sendable {
        /// OXXO reference number.
        public var number: String?

        public init(
            number: String? = nil
        ) {
            self.number = number
        }
    }
}

// payment_method_details_payment_record_p24
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordP24: Codable, Hashable, Sendable {
        /// The customer's bank.
        public var bank: Bank?
        /// Unique reference for this Przelewy24 payment.
        public var reference: String?
        /// Owner's verified full name.
        public var verifiedName: String?

        public init(
            bank: Bank? = nil,
            reference: String? = nil,
            verifiedName: String? = nil
        ) {
            self.bank = bank
            self.reference = reference
            self.verifiedName = verifiedName
        }

        /// The customer's bank.
        public enum Bank: String, Codable, Hashable, Sendable {
            case aliorBank = "alior_bank"
            case bankMillennium = "bank_millennium"
            case bankNowyBfgSa = "bank_nowy_bfg_sa"
            case bankPekaoSa = "bank_pekao_sa"
            case bankiSpbdzielcze = "banki_spbdzielcze"
            case blik
            case bnpParibas = "bnp_paribas"
            case boz
            case citiHandlowy = "citi_handlowy"
            case creditAgricole = "credit_agricole"
            case envelobank
            case etransferPocztowy24 = "etransfer_pocztowy24"
            case getinBank = "getin_bank"
            case ideabank
            case ing
            case inteligo
            case mbankMtransfer = "mbank_mtransfer"
            case nestPrzelew = "nest_przelew"
            case noblePay = "noble_pay"
            case pbacZIpko = "pbac_z_ipko"
            case plusBank = "plus_bank"
            case santanderPrzelew24 = "santander_przelew24"
            case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
            case toyotaBank = "toyota_bank"
            case velobank
            case volkswagenBank = "volkswagen_bank"
        }
    }
}

// payment_method_details_payment_record_pay_by_bank
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordPayByBank: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_details_payment_record_payco
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordPayco: Codable, Hashable, Sendable {
        /// A unique identifier for the buyer as determined by the local payment processor.
        public var buyerId: String?
        /// The Payco transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            buyerId: String? = nil,
            transactionId: String? = nil
        ) {
            self.buyerId = buyerId
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_paynow
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordPaynow: Codable, Hashable, Sendable {
        /// ID of the location that this transaction's reader is assigned to.
        public var location: String?
        /// ID of the reader this transaction was made on.
        public var reader: String?
        /// Reference number associated with this PayNow payment.
        public var reference: String?

        public init(
            location: String? = nil,
            reader: String? = nil,
            reference: String? = nil
        ) {
            self.location = location
            self.reader = reader
            self.reference = reference
        }
    }
}

// payment_method_details_payment_record_paypay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordPaypay: Codable, Hashable, Sendable {
        /// Uniquely identifies this particular PayPay account.
        public var fingerprint: String?

        public init(
            fingerprint: String? = nil
        ) {
            self.fingerprint = fingerprint
        }
    }
}

// payment_method_details_payment_record_payto
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordPayto: Codable, Hashable, Sendable {
        /// Bank-State-Branch number of the bank account.
        public var bsbNumber: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// ID of the mandate used to make this payment.
        public var mandate: String?
        /// The PayID alias for the bank account.
        public var payId: String?

        public init(
            bsbNumber: String? = nil,
            last4: String? = nil,
            mandate: String? = nil,
            payId: String? = nil
        ) {
            self.bsbNumber = bsbNumber
            self.last4 = last4
            self.mandate = mandate
            self.payId = payId
        }
    }
}

// payment_method_details_payment_record_pix
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordPix: Codable, Hashable, Sendable {
        /// Unique transaction id generated by BCB.
        public var bankTransactionId: String?
        /// ID of the multi use Mandate generated by the PaymentIntent or SetupIntent.
        public var mandate: String?

        public init(
            bankTransactionId: String? = nil,
            mandate: String? = nil
        ) {
            self.bankTransactionId = bankTransactionId
            self.mandate = mandate
        }
    }
}

// payment_method_details_payment_record_promptpay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordPromptpay: Codable, Hashable, Sendable {
        /// Bill reference generated by PromptPay.
        public var reference: String?

        public init(
            reference: String? = nil
        ) {
            self.reference = reference
        }
    }
}

// payment_method_details_payment_record_revolut_pay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordRevolutPay: Codable, Hashable, Sendable {
        public var funding: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFunding?
        /// The Revolut Pay transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            funding: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFunding? = nil,
            transactionId: String? = nil
        ) {
            self.funding = funding
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_samsung_pay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordSamsungPay: Codable, Hashable, Sendable {
        /// A unique identifier for the buyer as determined by the local payment processor.
        public var buyerId: String?
        /// The Samsung Pay transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            buyerId: String? = nil,
            transactionId: String? = nil
        ) {
            self.buyerId = buyerId
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_satispay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordSatispay: Codable, Hashable, Sendable {
        /// The Satispay transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            transactionId: String? = nil
        ) {
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_scalapay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordScalapay: Codable, Hashable, Sendable {
        /// The Scalapay transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            transactionId: String? = nil
        ) {
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_sepa_debit
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordSepaDebit: Codable, Hashable, Sendable {
        /// Bank code of bank associated with the bank account.
        public var bankCode: String?
        /// Branch code of bank associated with the bank account.
        public var branchCode: String?
        /// Two-letter ISO code representing the country the bank account is located in.
        public var country: String?
        /// Estimated date to debit the customer's bank account.
        public var expectedDebitDate: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Last four characters of the IBAN.
        public var last4: String?
        /// Find the ID of the mandate used for this payment under the payment_method_details.sepa_debit.mandate property on the.
        public var mandate: String?

        public init(
            bankCode: String? = nil,
            branchCode: String? = nil,
            country: String? = nil,
            expectedDebitDate: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandate: String? = nil
        ) {
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.country = country
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandate = mandate
        }
    }
}

// payment_method_details_payment_record_sequra
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordSequra: Codable, Hashable, Sendable {
        /// The SeQura transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            transactionId: String? = nil
        ) {
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_sofort
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordSofort: Codable, Hashable, Sendable {
        /// Bank code of bank associated with the bank account.
        public var bankCode: String?
        /// Name of the bank associated with the bank account.
        public var bankName: String?
        /// Bank Identifier Code of the bank associated with the bank account.
        public var bic: String?
        /// Two-letter ISO code representing the country the bank account is located in.
        public var country: String?
        /// The ID of the SEPA Direct Debit PaymentMethod which was generated by this Charge.
        @Expandable<Stripe.Ref.PaymentMethod> public var generatedSepaDebit: String?
        /// The mandate for the SEPA Direct Debit PaymentMethod which was generated by this Charge.
        @Expandable<Stripe.Ref.Mandate> public var generatedSepaDebitMandate: String?
        /// Last four characters of the IBAN.
        public var ibanLast4: String?
        /// Preferred language of the SOFORT authorization page that the customer is redirected to.
        public var preferredLanguage: PreferredLanguage?
        /// Owner's verified full name.
        public var verifiedName: String?

        public init(
            bankCode: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            country: String? = nil,
            generatedSepaDebit: String? = nil,
            generatedSepaDebitMandate: String? = nil,
            ibanLast4: String? = nil,
            preferredLanguage: PreferredLanguage? = nil,
            verifiedName: String? = nil
        ) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self.country = country
            self._generatedSepaDebit = Expandable(id: generatedSepaDebit)
            self._generatedSepaDebitMandate = Expandable(id: generatedSepaDebitMandate)
            self.ibanLast4 = ibanLast4
            self.preferredLanguage = preferredLanguage
            self.verifiedName = verifiedName
        }

        /// Preferred language of the SOFORT authorization page that the customer is redirected to.
        public enum PreferredLanguage: String, Codable, Hashable, Sendable {
            case de
            case en
            case es
            case fr
            case it
            case nl
            case pl
        }
    }
}

// payment_method_details_payment_record_sunbit
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordSunbit: Codable, Hashable, Sendable {
        /// The Sunbit transaction ID associated with this payment.
        public var transactionId: String?

        public init(
            transactionId: String? = nil
        ) {
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_swish
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordSwish: Codable, Hashable, Sendable {
        /// Uniquely identifies the payer's Swish account.
        public var fingerprint: String?
        /// Payer bank reference number for the payment.
        public var paymentReference: String?
        /// The last four digits of the Swish account phone number.
        public var verifiedPhoneLast4: String?

        public init(
            fingerprint: String? = nil,
            paymentReference: String? = nil,
            verifiedPhoneLast4: String? = nil
        ) {
            self.fingerprint = fingerprint
            self.paymentReference = paymentReference
            self.verifiedPhoneLast4 = verifiedPhoneLast4
        }
    }
}

// payment_method_details_payment_record_twint
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordTwint: Codable, Hashable, Sendable {
        /// ID of the multi use Mandate generated by the PaymentIntent or SetupIntent.
        public var mandate: String?

        public init(
            mandate: String? = nil
        ) {
            self.mandate = mandate
        }
    }
}

// payment_method_details_payment_record_upi
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordUpi: Codable, Hashable, Sendable {
        /// Customer's unique Virtual Payment Address.
        public var vpa: String?

        public init(
            vpa: String? = nil
        ) {
            self.vpa = vpa
        }
    }
}

// payment_method_details_payment_record_us_bank_account
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordUsBankAccount: Codable, Hashable, Sendable {
        /// The type of entity that holds the account.
        public var accountHolderType: AccountHolderType?
        /// The type of the bank account.
        public var accountType: AccountType?
        /// Name of the bank associated with the bank account.
        public var bankName: String?
        /// Estimated date to debit the customer's bank account.
        public var expectedDebitDate: String?
        /// Uniquely identifies this particular bank account.
        public var fingerprint: String?
        /// Last four digits of the bank account number.
        public var last4: String?
        /// ID of the mandate used to make this payment.
        @Expandable<Stripe.Ref.Mandate> public var mandate: String?
        /// The ACH payment reference for this transaction.
        public var paymentReference: String?
        /// The routing number for the bank account.
        public var routingNumber: String?

        public init(
            accountHolderType: AccountHolderType? = nil,
            accountType: AccountType? = nil,
            bankName: String? = nil,
            expectedDebitDate: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandate: String? = nil,
            paymentReference: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.bankName = bankName
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.last4 = last4
            self._mandate = Expandable(id: mandate)
            self.paymentReference = paymentReference
            self.routingNumber = routingNumber
        }

        /// The type of entity that holds the account.
        public enum AccountHolderType: String, Codable, Hashable, Sendable {
            case company
            case individual
        }

        /// The type of the bank account.
        public enum AccountType: String, Codable, Hashable, Sendable {
            case checking
            case savings
        }
    }
}

// payment_method_details_payment_record_wechat_pay
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordWechatPay: Codable, Hashable, Sendable {
        /// Uniquely identifies this particular WeChat Pay account.
        public var fingerprint: String?
        /// ID of the location that this transaction's reader is assigned to.
        public var location: String?
        /// ID of the reader this transaction was made on.
        public var reader: String?
        /// Transaction ID of this particular WeChat Pay transaction.
        public var transactionId: String?

        public init(
            fingerprint: String? = nil,
            location: String? = nil,
            reader: String? = nil,
            transactionId: String? = nil
        ) {
            self.fingerprint = fingerprint
            self.location = location
            self.reader = reader
            self.transactionId = transactionId
        }
    }
}

// payment_method_details_payment_record_zip
extension Stripe.Shared {
    public struct PaymentMethodDetailsPaymentRecordZip: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payment_method_options_us_bank_account_mandate_options
extension Stripe.Shared {
    public struct PaymentMethodOptionsUsBankAccountMandateOptions: Codable, Hashable, Sendable {
        /// Mandate collection method.
        public var collectionMethod: String?

        public init(
            collectionMethod: String? = nil
        ) {
            self.collectionMethod = collectionMethod
        }
    }
}

// payments_primitives_payment_records_resource_address
extension Stripe.Shared {
    /// A representation of a physical address.
    public struct PaymentsPrimitivesPaymentRecordsResourceAddress: Codable, Hashable, Sendable {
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

// payments_primitives_payment_records_resource_amount
extension Stripe.Shared {
    /// A representation of an amount of money, consisting of an amount and a currency.
    public struct PaymentsPrimitivesPaymentRecordsResourceAmount: Codable, Hashable, Sendable {
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// A positive integer representing the amount in the currency's minor unit.
        public var value: Int?

        public init(
            currency: Stripe.Currency? = nil,
            value: Int? = nil
        ) {
            self.currency = currency
            self.value = value
        }
    }
}

// payments_primitives_payment_records_resource_billing_details
extension Stripe.Shared {
    /// Billing details used by the customer for this payment.
    public struct PaymentsPrimitivesPaymentRecordsResourceBillingDetails: Codable, Hashable, Sendable {
        public var address: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceAddress?
        /// The billing email associated with the method of payment.
        public var email: String?
        /// The billing name associated with the method of payment.
        public var name: String?
        /// The billing phone number associated with the method of payment.
        public var phone: String?

        public init(
            address: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceAddress? = nil,
            email: String? = nil,
            name: String? = nil,
            phone: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

// payments_primitives_payment_records_resource_customer_details
extension Stripe.Shared {
    /// Information about the customer for this payment.
    public struct PaymentsPrimitivesPaymentRecordsResourceCustomerDetails: Codable, Hashable, Sendable {
        /// ID of the Stripe Customer associated with this payment.
        public var customer: String?
        /// The customer's email address.
        public var email: String?
        /// The customer's name.
        public var name: String?
        /// The customer's phone number.
        public var phone: String?

        public init(
            customer: String? = nil,
            email: String? = nil,
            name: String? = nil,
            phone: String? = nil
        ) {
            self.customer = customer
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details
extension Stripe.Shared {
    /// Details of the card used for this payment attempt.
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails: Codable, Hashable, Sendable {
        /// The authorization code of the payment.
        public var authorizationCode: String?
        /// Card brand.
        public var brand: Brand?
        /// When using manual capture, a future timestamp at which the charge will be automatically refunded if uncaptured.
        public var captureBefore: Date?
        /// Check results by Card networks on Card address and CVC at time of payment.
        public var checks: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks?
        /// Two-letter ISO code representing the country of the card.
        public var country: String?
        /// A high-level description of the type of cards issued in this range.
        public var description: String?
        /// Two-digit number representing the card's expiration month.
        public var expMonth: Int?
        /// Four-digit number representing the card's expiration year.
        public var expYear: Int?
        /// Uniquely identifies this particular card number.
        public var fingerprint: String?
        /// Card funding type.
        public var funding: Funding?
        /// Issuer identification number of the card.
        public var iin: String?
        /// Installment details for this payment.
        public var installments: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallments?
        /// The name of the card's issuing bank.
        public var issuer: String?
        /// The last four digits of the card.
        public var last4: String?
        /// True if this payment was marked as MOTO and out of scope for SCA.
        public var moto: Bool?
        /// Identifies which network this charge was processed on.
        public var network: Network?
        /// Advice code from the card network for the failed payment.
        public var networkAdviceCode: String?
        /// Decline code from the card network for the failed payment.
        public var networkDeclineCode: String?
        /// If this card has network token credentials, this contains the details of the network token credentials.
        public var networkToken: Stripe.Shared.NetworkToken?
        /// This is used by the financial networks to identify a transaction.
        public var networkTransactionId: String?
        /// The transaction type that was passed for an off-session, Merchant-Initiated transaction, one of `recurring` or.
        public var storedCredentialUsage: StoredCredentialUsage?
        /// Populated if this transaction used 3D Secure authentication.
        public var threeDSecure: Stripe.Shared.ThreeDSecure?
        /// If this Card is part of a card wallet, this contains the details of the card wallet.
        public var wallet: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWallet?

        public init(
            authorizationCode: String? = nil,
            brand: Brand? = nil,
            captureBefore: Date? = nil,
            checks: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks? = nil,
            country: String? = nil,
            description: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            fingerprint: String? = nil,
            funding: Funding? = nil,
            iin: String? = nil,
            installments: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallments? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            moto: Bool? = nil,
            network: Network? = nil,
            networkAdviceCode: String? = nil,
            networkDeclineCode: String? = nil,
            networkToken: Stripe.Shared.NetworkToken? = nil,
            networkTransactionId: String? = nil,
            storedCredentialUsage: StoredCredentialUsage? = nil,
            threeDSecure: Stripe.Shared.ThreeDSecure? = nil,
            wallet: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWallet? = nil
        ) {
            self.authorizationCode = authorizationCode
            self.brand = brand
            self.captureBefore = captureBefore
            self.checks = checks
            self.country = country
            self.description = description
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.iin = iin
            self.installments = installments
            self.issuer = issuer
            self.last4 = last4
            self.moto = moto
            self.network = network
            self.networkAdviceCode = networkAdviceCode
            self.networkDeclineCode = networkDeclineCode
            self.networkToken = networkToken
            self.networkTransactionId = networkTransactionId
            self.storedCredentialUsage = storedCredentialUsage
            self.threeDSecure = threeDSecure
            self.wallet = wallet
        }

        /// Card brand.
        public enum Brand: String, Codable, Hashable, Sendable {
            case amex
            case cartesBancaires = "cartes_bancaires"
            case diners
            case discover
            case eftposAu = "eftpos_au"
            case interac
            case jcb
            case link
            case mastercard
            case unionpay
            case unknown
            case visa
        }

        /// Card funding type.
        public enum Funding: String, Codable, Hashable, Sendable {
            case credit
            case debit
            case prepaid
            case unknown
        }

        /// Identifies which network this charge was processed on.
        public enum Network: String, Codable, Hashable, Sendable {
            case amex
            case cartesBancaires = "cartes_bancaires"
            case diners
            case discover
            case eftposAu = "eftpos_au"
            case interac
            case jcb
            case link
            case mastercard
            case unionpay
            case unknown
            case visa
        }

        /// The transaction type that was passed for an off-session, Merchant-Initiated transaction, one of `recurring` or.
        public enum StoredCredentialUsage: String, Codable, Hashable, Sendable {
            case installment
            case recurring
            case unscheduled
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_checks
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks: Codable, Hashable, Sendable {
        /// If you provide a value for `address.line1`, the check result is one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public var addressLine1Check: AddressLine1Check?
        /// If you provide an address postal code, the check result is one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public var addressPostalCodeCheck: AddressPostalCodeCheck?
        /// If you provide a CVC, the check results is one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public var cvcCheck: CvcCheck?

        public init(
            addressLine1Check: AddressLine1Check? = nil,
            addressPostalCodeCheck: AddressPostalCodeCheck? = nil,
            cvcCheck: CvcCheck? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressPostalCodeCheck = addressPostalCodeCheck
            self.cvcCheck = cvcCheck
        }

        /// If you provide a value for `address.line1`, the check result is one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public enum AddressLine1Check: String, Codable, Hashable, Sendable {
            case fail
            case pass
            case unavailable
            case unchecked
        }

        /// If you provide an address postal code, the check result is one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public enum AddressPostalCodeCheck: String, Codable, Hashable, Sendable {
            case fail
            case pass
            case unavailable
            case unchecked
        }

        /// If you provide a CVC, the check results is one of `pass`, `fail`, `unavailable`, or `unchecked`.
        public enum CvcCheck: String, Codable, Hashable, Sendable {
            case fail
            case pass
            case unavailable
            case unchecked
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_installments
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallments: Codable, Hashable, Sendable {
        /// Installment plan selected for the payment.
        public var plan: Stripe.Shared.Plan?

        public init(
            plan: Stripe.Shared.Plan? = nil
        ) {
            self.plan = plan
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_wallet
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWallet: Codable, Hashable, Sendable {
        /// The last four digits of the device account number.
        public var dynamicLast4: String?
        /// The type of the card wallet, one of `apple_pay`, `google_pay`, or `link`.
        public var `type`: String?
        /// The payload `type` selects.
        public var details: Details

        fileprivate enum CodingKeys: String, CodingKey {
            case dynamicLast4
            case `type`
            case applePay
            case googlePay
            case link
        }

        public init(
            dynamicLast4: String? = nil,
            `type`: String? = nil,
            details: Details
        ) {
            self.dynamicLast4 = dynamicLast4
            self.`type` = `type`
            self.details = details
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.dynamicLast4 = try container.decodeIfPresent(String.self, forKey: .dynamicLast4)
            self.`type` = try container.decodeIfPresent(String.self, forKey: .`type`)
            self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeIfPresent(dynamicLast4, forKey: .dynamicLast4)
            try container.encodeIfPresent(`type`, forKey: .`type`)
            try details.encode(into: &container)
        }

        /// The payload `type` selects; `unknown` carries a type this package does not model.
        public indirect enum Details: Hashable, Sendable {
            case applePay(Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceApplePay)
            case googlePay(Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceGooglePay)
            case link(Stripe.Shared.Link)
            case unknown(type: String)

            public var applePay: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceApplePay? {
                if case .applePay(let value) = self { return value }
                return nil
            }
            public var googlePay: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceGooglePay? {
                if case .googlePay(let value) = self { return value }
                return nil
            }
            public var link: Stripe.Shared.Link? {
                if case .link(let value) = self { return value }
                return nil
            }

            fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                switch type {
                case "apple_pay":
                    if let value = try container.decodeIfPresent(
                        Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceApplePay.self,
                        forKey: .applePay
                    ) {
                        self = .applePay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "google_pay":
                    if let value = try container.decodeIfPresent(
                        Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceGooglePay.self,
                        forKey: .googlePay
                    ) {
                        self = .googlePay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "link":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Link.self, forKey: .link) {
                        self = .link(value)
                    } else {
                        self = .unknown(type: type)
                    }
                default: self = .unknown(type: type)
                }
            }

            fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                switch self {
                case .applePay(let value): try container.encode(value, forKey: .applePay)
                case .googlePay(let value): try container.encode(value, forKey: .googlePay)
                case .link(let value): try container.encode(value, forKey: .link)
                default: break
                }
            }
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_wallet_resource_apple_pay
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceApplePay: Codable, Hashable, Sendable {
        /// Type of the apple_pay transaction, one of `apple_pay` or `apple_pay_later`.
        public var `type`: String?

        public init(
            `type`: String? = nil
        ) {
            self.`type` = `type`
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_wallet_resource_google_pay
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceGooglePay: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payments_primitives_payment_records_resource_payment_method_details
extension Stripe.Shared {
    /// Details about the Payment Method used in this payment attempt.
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodDetails: Codable, Hashable, Sendable {
        /// ID of the Stripe PaymentMethod used to make this payment.
        public var paymentMethod: String?
        /// The type of transaction-specific details of the payment method used in the payment.
        public var `type`: String?
        /// The payload `type` selects.
        public var details: Details

        fileprivate enum CodingKeys: String, CodingKey {
            case paymentMethod
            case `type`
            case achCreditTransfer
            case achDebit
            case acssDebit
            case affirm
            case afterpayClearpay
            case alipay
            case alma
            case amazonPay
            case auBecsDebit
            case bacsDebit
            case bancontact
            case billie
            case billingDetails
            case bizum
            case blik
            case boleto
            case card
            case cardPresent
            case cashapp
            case crypto
            case custom
            case customerBalance
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case interacPresent
            case kakaoPay
            case klarna
            case konbini
            case krCard
            case link
            case mbWay
            case mobilepay
            case momo
            case multibanco
            case naverPay
            case nzBankAccount
            case oxxo
            case p24
            case payByBank
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case revolutPay
            case samsungPay
            case satispay
            case scalapay
            case sepaCreditTransfer
            case sepaDebit
            case sequra
            case sofort
            case stripeAccount
            case sunbit
            case swish
            case twint
            case upi
            case usBankAccount
            case wechat
            case wechatPay
            case zip
        }

        public init(
            paymentMethod: String? = nil,
            `type`: String? = nil,
            details: Details
        ) {
            self.paymentMethod = paymentMethod
            self.`type` = `type`
            self.details = details
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.paymentMethod = try container.decodeIfPresent(String.self, forKey: .paymentMethod)
            self.`type` = try container.decodeIfPresent(String.self, forKey: .`type`)
            self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeIfPresent(paymentMethod, forKey: .paymentMethod)
            try container.encodeIfPresent(`type`, forKey: .`type`)
            try details.encode(into: &container)
        }

        /// The payload `type` selects; `unknown` carries a type this package does not model.
        public indirect enum Details: Hashable, Sendable {
            case achCreditTransfer(Stripe.Shared.AchCreditTransfer)
            case achDebit(Stripe.Shared.AchDebit)
            case acssDebit(Stripe.Shared.PaymentMethodDetailsPaymentRecordAcssDebit)
            case affirm(Stripe.Shared.PaymentMethodDetailsPaymentRecordAffirm)
            case afterpayClearpay(Stripe.Shared.PaymentMethodDetailsPaymentRecordAfterpayClearpay)
            case alipay(Stripe.Shared.PaymentMethodDetailsPaymentRecordAlipay)
            case alma(Stripe.Shared.PaymentMethodDetailsPaymentRecordAlma)
            case amazonPay(Stripe.Shared.PaymentMethodDetailsPaymentRecordAmazonPay)
            case auBecsDebit(Stripe.Shared.PaymentMethodDetailsPaymentRecordAuBecsDebit)
            case bacsDebit(Stripe.Shared.PaymentMethodDetailsPaymentRecordBacsDebit)
            case bancontact(Stripe.Shared.PaymentMethodDetailsPaymentRecordBancontact)
            case billie(Stripe.Shared.PaymentMethodDetailsPaymentRecordBillie)
            case billingDetails(Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceBillingDetails)
            case bizum(Stripe.Shared.PaymentMethodDetailsPaymentRecordBizum)
            case blik(Stripe.Shared.PaymentMethodDetailsPaymentRecordBlik)
            case boleto(Stripe.Shared.PaymentMethodDetailsPaymentRecordBoleto)
            case card(Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails)
            case cardPresent(Stripe.Shared.CardPresent)
            case cashapp(Stripe.Shared.PaymentMethodDetailsPaymentRecordCashapp)
            case crypto(Stripe.Shared.Crypto)
            case custom(Stripe.Shared.Custom)
            case customerBalance(Stripe.Shared.PaymentMethodDetailsCustomerBalance)
            case eps(Stripe.Shared.PaymentMethodDetailsPaymentRecordEps)
            case fpx(Stripe.Shared.Fpx)
            case giropay(Stripe.Shared.PaymentMethodDetailsPaymentRecordGiropay)
            case grabpay(Stripe.Shared.Grabpay)
            case ideal(Stripe.Shared.PaymentMethodDetailsPaymentRecordIdeal)
            case interacPresent(Stripe.Shared.InteracPresent)
            case kakaoPay(Stripe.Shared.PaymentMethodDetailsPaymentRecordKakaoPay)
            case klarna(Stripe.Shared.PaymentMethodDetailsPaymentRecordKlarna)
            case konbini(Stripe.Shared.PaymentMethodDetailsPaymentRecordKonbini)
            case krCard(Stripe.Shared.KrCard)
            case link(Stripe.Shared.PaymentMethodDetailsPaymentRecordLink)
            case mbWay(Stripe.Shared.PaymentMethodDetailsPaymentRecordMbWay)
            case mobilepay(Stripe.Shared.PaymentMethodDetailsPaymentRecordMobilepay)
            case momo(Stripe.Shared.Momo)
            case multibanco(Stripe.Shared.PaymentMethodDetailsPaymentRecordMultibanco)
            case naverPay(Stripe.Shared.PaymentMethodDetailsPaymentRecordNaverPay)
            case nzBankAccount(Stripe.Shared.PaymentMethodDetailsPaymentRecordNzBankAccount)
            case oxxo(Stripe.Shared.PaymentMethodDetailsPaymentRecordOxxo)
            case p24(Stripe.Shared.PaymentMethodDetailsPaymentRecordP24)
            case payByBank(Stripe.Shared.PaymentMethodDetailsPaymentRecordPayByBank)
            case payco(Stripe.Shared.PaymentMethodDetailsPaymentRecordPayco)
            case paynow(Stripe.Shared.PaymentMethodDetailsPaymentRecordPaynow)
            case paypal(Stripe.Shared.Paypal)
            case paypay(Stripe.Shared.PaymentMethodDetailsPaymentRecordPaypay)
            case payto(Stripe.Shared.PaymentMethodDetailsPaymentRecordPayto)
            case pix(Stripe.Shared.PaymentMethodDetailsPaymentRecordPix)
            case promptpay(Stripe.Shared.PaymentMethodDetailsPaymentRecordPromptpay)
            case revolutPay(Stripe.Shared.PaymentMethodDetailsPaymentRecordRevolutPay)
            case samsungPay(Stripe.Shared.PaymentMethodDetailsPaymentRecordSamsungPay)
            case satispay(Stripe.Shared.PaymentMethodDetailsPaymentRecordSatispay)
            case scalapay(Stripe.Shared.PaymentMethodDetailsPaymentRecordScalapay)
            case sepaCreditTransfer(Stripe.Shared.SepaCreditTransfer)
            case sepaDebit(Stripe.Shared.PaymentMethodDetailsPaymentRecordSepaDebit)
            case sequra(Stripe.Shared.PaymentMethodDetailsPaymentRecordSequra)
            case sofort(Stripe.Shared.PaymentMethodDetailsPaymentRecordSofort)
            case stripeAccount(Stripe.Shared.StripeAccount)
            case sunbit(Stripe.Shared.PaymentMethodDetailsPaymentRecordSunbit)
            case swish(Stripe.Shared.PaymentMethodDetailsPaymentRecordSwish)
            case twint(Stripe.Shared.PaymentMethodDetailsPaymentRecordTwint)
            case upi(Stripe.Shared.PaymentMethodDetailsPaymentRecordUpi)
            case usBankAccount(Stripe.Shared.PaymentMethodDetailsPaymentRecordUsBankAccount)
            case wechat(Stripe.Shared.Wechat)
            case wechatPay(Stripe.Shared.PaymentMethodDetailsPaymentRecordWechatPay)
            case zip(Stripe.Shared.PaymentMethodDetailsPaymentRecordZip)
            case unknown(type: String)

            public var achCreditTransfer: Stripe.Shared.AchCreditTransfer? {
                if case .achCreditTransfer(let value) = self { return value }
                return nil
            }
            public var achDebit: Stripe.Shared.AchDebit? {
                if case .achDebit(let value) = self { return value }
                return nil
            }
            public var acssDebit: Stripe.Shared.PaymentMethodDetailsPaymentRecordAcssDebit? {
                if case .acssDebit(let value) = self { return value }
                return nil
            }
            public var affirm: Stripe.Shared.PaymentMethodDetailsPaymentRecordAffirm? {
                if case .affirm(let value) = self { return value }
                return nil
            }
            public var afterpayClearpay: Stripe.Shared.PaymentMethodDetailsPaymentRecordAfterpayClearpay? {
                if case .afterpayClearpay(let value) = self { return value }
                return nil
            }
            public var alipay: Stripe.Shared.PaymentMethodDetailsPaymentRecordAlipay? {
                if case .alipay(let value) = self { return value }
                return nil
            }
            public var alma: Stripe.Shared.PaymentMethodDetailsPaymentRecordAlma? {
                if case .alma(let value) = self { return value }
                return nil
            }
            public var amazonPay: Stripe.Shared.PaymentMethodDetailsPaymentRecordAmazonPay? {
                if case .amazonPay(let value) = self { return value }
                return nil
            }
            public var auBecsDebit: Stripe.Shared.PaymentMethodDetailsPaymentRecordAuBecsDebit? {
                if case .auBecsDebit(let value) = self { return value }
                return nil
            }
            public var bacsDebit: Stripe.Shared.PaymentMethodDetailsPaymentRecordBacsDebit? {
                if case .bacsDebit(let value) = self { return value }
                return nil
            }
            public var bancontact: Stripe.Shared.PaymentMethodDetailsPaymentRecordBancontact? {
                if case .bancontact(let value) = self { return value }
                return nil
            }
            public var billie: Stripe.Shared.PaymentMethodDetailsPaymentRecordBillie? {
                if case .billie(let value) = self { return value }
                return nil
            }
            public var billingDetails: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceBillingDetails? {
                if case .billingDetails(let value) = self { return value }
                return nil
            }
            public var bizum: Stripe.Shared.PaymentMethodDetailsPaymentRecordBizum? {
                if case .bizum(let value) = self { return value }
                return nil
            }
            public var blik: Stripe.Shared.PaymentMethodDetailsPaymentRecordBlik? {
                if case .blik(let value) = self { return value }
                return nil
            }
            public var boleto: Stripe.Shared.PaymentMethodDetailsPaymentRecordBoleto? {
                if case .boleto(let value) = self { return value }
                return nil
            }
            public var card: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails? {
                if case .card(let value) = self { return value }
                return nil
            }
            public var cardPresent: Stripe.Shared.CardPresent? {
                if case .cardPresent(let value) = self { return value }
                return nil
            }
            public var cashapp: Stripe.Shared.PaymentMethodDetailsPaymentRecordCashapp? {
                if case .cashapp(let value) = self { return value }
                return nil
            }
            public var crypto: Stripe.Shared.Crypto? {
                if case .crypto(let value) = self { return value }
                return nil
            }
            public var custom: Stripe.Shared.Custom? {
                if case .custom(let value) = self { return value }
                return nil
            }
            public var customerBalance: Stripe.Shared.PaymentMethodDetailsCustomerBalance? {
                if case .customerBalance(let value) = self { return value }
                return nil
            }
            public var eps: Stripe.Shared.PaymentMethodDetailsPaymentRecordEps? {
                if case .eps(let value) = self { return value }
                return nil
            }
            public var fpx: Stripe.Shared.Fpx? {
                if case .fpx(let value) = self { return value }
                return nil
            }
            public var giropay: Stripe.Shared.PaymentMethodDetailsPaymentRecordGiropay? {
                if case .giropay(let value) = self { return value }
                return nil
            }
            public var grabpay: Stripe.Shared.Grabpay? {
                if case .grabpay(let value) = self { return value }
                return nil
            }
            public var ideal: Stripe.Shared.PaymentMethodDetailsPaymentRecordIdeal? {
                if case .ideal(let value) = self { return value }
                return nil
            }
            public var interacPresent: Stripe.Shared.InteracPresent? {
                if case .interacPresent(let value) = self { return value }
                return nil
            }
            public var kakaoPay: Stripe.Shared.PaymentMethodDetailsPaymentRecordKakaoPay? {
                if case .kakaoPay(let value) = self { return value }
                return nil
            }
            public var klarna: Stripe.Shared.PaymentMethodDetailsPaymentRecordKlarna? {
                if case .klarna(let value) = self { return value }
                return nil
            }
            public var konbini: Stripe.Shared.PaymentMethodDetailsPaymentRecordKonbini? {
                if case .konbini(let value) = self { return value }
                return nil
            }
            public var krCard: Stripe.Shared.KrCard? {
                if case .krCard(let value) = self { return value }
                return nil
            }
            public var link: Stripe.Shared.PaymentMethodDetailsPaymentRecordLink? {
                if case .link(let value) = self { return value }
                return nil
            }
            public var mbWay: Stripe.Shared.PaymentMethodDetailsPaymentRecordMbWay? {
                if case .mbWay(let value) = self { return value }
                return nil
            }
            public var mobilepay: Stripe.Shared.PaymentMethodDetailsPaymentRecordMobilepay? {
                if case .mobilepay(let value) = self { return value }
                return nil
            }
            public var momo: Stripe.Shared.Momo? {
                if case .momo(let value) = self { return value }
                return nil
            }
            public var multibanco: Stripe.Shared.PaymentMethodDetailsPaymentRecordMultibanco? {
                if case .multibanco(let value) = self { return value }
                return nil
            }
            public var naverPay: Stripe.Shared.PaymentMethodDetailsPaymentRecordNaverPay? {
                if case .naverPay(let value) = self { return value }
                return nil
            }
            public var nzBankAccount: Stripe.Shared.PaymentMethodDetailsPaymentRecordNzBankAccount? {
                if case .nzBankAccount(let value) = self { return value }
                return nil
            }
            public var oxxo: Stripe.Shared.PaymentMethodDetailsPaymentRecordOxxo? {
                if case .oxxo(let value) = self { return value }
                return nil
            }
            public var p24: Stripe.Shared.PaymentMethodDetailsPaymentRecordP24? {
                if case .p24(let value) = self { return value }
                return nil
            }
            public var payByBank: Stripe.Shared.PaymentMethodDetailsPaymentRecordPayByBank? {
                if case .payByBank(let value) = self { return value }
                return nil
            }
            public var payco: Stripe.Shared.PaymentMethodDetailsPaymentRecordPayco? {
                if case .payco(let value) = self { return value }
                return nil
            }
            public var paynow: Stripe.Shared.PaymentMethodDetailsPaymentRecordPaynow? {
                if case .paynow(let value) = self { return value }
                return nil
            }
            public var paypal: Stripe.Shared.Paypal? {
                if case .paypal(let value) = self { return value }
                return nil
            }
            public var paypay: Stripe.Shared.PaymentMethodDetailsPaymentRecordPaypay? {
                if case .paypay(let value) = self { return value }
                return nil
            }
            public var payto: Stripe.Shared.PaymentMethodDetailsPaymentRecordPayto? {
                if case .payto(let value) = self { return value }
                return nil
            }
            public var pix: Stripe.Shared.PaymentMethodDetailsPaymentRecordPix? {
                if case .pix(let value) = self { return value }
                return nil
            }
            public var promptpay: Stripe.Shared.PaymentMethodDetailsPaymentRecordPromptpay? {
                if case .promptpay(let value) = self { return value }
                return nil
            }
            public var revolutPay: Stripe.Shared.PaymentMethodDetailsPaymentRecordRevolutPay? {
                if case .revolutPay(let value) = self { return value }
                return nil
            }
            public var samsungPay: Stripe.Shared.PaymentMethodDetailsPaymentRecordSamsungPay? {
                if case .samsungPay(let value) = self { return value }
                return nil
            }
            public var satispay: Stripe.Shared.PaymentMethodDetailsPaymentRecordSatispay? {
                if case .satispay(let value) = self { return value }
                return nil
            }
            public var scalapay: Stripe.Shared.PaymentMethodDetailsPaymentRecordScalapay? {
                if case .scalapay(let value) = self { return value }
                return nil
            }
            public var sepaCreditTransfer: Stripe.Shared.SepaCreditTransfer? {
                if case .sepaCreditTransfer(let value) = self { return value }
                return nil
            }
            public var sepaDebit: Stripe.Shared.PaymentMethodDetailsPaymentRecordSepaDebit? {
                if case .sepaDebit(let value) = self { return value }
                return nil
            }
            public var sequra: Stripe.Shared.PaymentMethodDetailsPaymentRecordSequra? {
                if case .sequra(let value) = self { return value }
                return nil
            }
            public var sofort: Stripe.Shared.PaymentMethodDetailsPaymentRecordSofort? {
                if case .sofort(let value) = self { return value }
                return nil
            }
            public var stripeAccount: Stripe.Shared.StripeAccount? {
                if case .stripeAccount(let value) = self { return value }
                return nil
            }
            public var sunbit: Stripe.Shared.PaymentMethodDetailsPaymentRecordSunbit? {
                if case .sunbit(let value) = self { return value }
                return nil
            }
            public var swish: Stripe.Shared.PaymentMethodDetailsPaymentRecordSwish? {
                if case .swish(let value) = self { return value }
                return nil
            }
            public var twint: Stripe.Shared.PaymentMethodDetailsPaymentRecordTwint? {
                if case .twint(let value) = self { return value }
                return nil
            }
            public var upi: Stripe.Shared.PaymentMethodDetailsPaymentRecordUpi? {
                if case .upi(let value) = self { return value }
                return nil
            }
            public var usBankAccount: Stripe.Shared.PaymentMethodDetailsPaymentRecordUsBankAccount? {
                if case .usBankAccount(let value) = self { return value }
                return nil
            }
            public var wechat: Stripe.Shared.Wechat? {
                if case .wechat(let value) = self { return value }
                return nil
            }
            public var wechatPay: Stripe.Shared.PaymentMethodDetailsPaymentRecordWechatPay? {
                if case .wechatPay(let value) = self { return value }
                return nil
            }
            public var zip: Stripe.Shared.PaymentMethodDetailsPaymentRecordZip? {
                if case .zip(let value) = self { return value }
                return nil
            }

            fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                switch type {
                case "ach_credit_transfer":
                    if let value = try container.decodeIfPresent(Stripe.Shared.AchCreditTransfer.self, forKey: .achCreditTransfer) {
                        self = .achCreditTransfer(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "ach_debit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.AchDebit.self, forKey: .achDebit) {
                        self = .achDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "acss_debit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordAcssDebit.self, forKey: .acssDebit) {
                        self = .acssDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "affirm":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordAffirm.self, forKey: .affirm) {
                        self = .affirm(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "afterpay_clearpay":
                    if let value = try container.decodeIfPresent(
                        Stripe.Shared.PaymentMethodDetailsPaymentRecordAfterpayClearpay.self,
                        forKey: .afterpayClearpay
                    ) {
                        self = .afterpayClearpay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "alipay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordAlipay.self, forKey: .alipay) {
                        self = .alipay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "alma":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordAlma.self, forKey: .alma) {
                        self = .alma(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "amazon_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordAmazonPay.self, forKey: .amazonPay) {
                        self = .amazonPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "au_becs_debit":
                    if let value = try container.decodeIfPresent(
                        Stripe.Shared.PaymentMethodDetailsPaymentRecordAuBecsDebit.self,
                        forKey: .auBecsDebit
                    ) {
                        self = .auBecsDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "bacs_debit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordBacsDebit.self, forKey: .bacsDebit) {
                        self = .bacsDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "bancontact":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordBancontact.self, forKey: .bancontact)
                    {
                        self = .bancontact(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "billie":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordBillie.self, forKey: .billie) {
                        self = .billie(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "billing_details":
                    if let value = try container.decodeIfPresent(
                        Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceBillingDetails.self,
                        forKey: .billingDetails
                    ) {
                        self = .billingDetails(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "bizum":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordBizum.self, forKey: .bizum) {
                        self = .bizum(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "blik":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordBlik.self, forKey: .blik) {
                        self = .blik(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "boleto":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordBoleto.self, forKey: .boleto) {
                        self = .boleto(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "card":
                    if let value = try container.decodeIfPresent(
                        Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.self,
                        forKey: .card
                    ) {
                        self = .card(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "card_present":
                    if let value = try container.decodeIfPresent(Stripe.Shared.CardPresent.self, forKey: .cardPresent) {
                        self = .cardPresent(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "cashapp":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordCashapp.self, forKey: .cashapp) {
                        self = .cashapp(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "crypto":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Crypto.self, forKey: .crypto) {
                        self = .crypto(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "custom":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Custom.self, forKey: .custom) {
                        self = .custom(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "customer_balance":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsCustomerBalance.self, forKey: .customerBalance) {
                        self = .customerBalance(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "eps":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordEps.self, forKey: .eps) {
                        self = .eps(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "fpx":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Fpx.self, forKey: .fpx) {
                        self = .fpx(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "giropay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordGiropay.self, forKey: .giropay) {
                        self = .giropay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "grabpay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Grabpay.self, forKey: .grabpay) {
                        self = .grabpay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "ideal":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordIdeal.self, forKey: .ideal) {
                        self = .ideal(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "interac_present":
                    if let value = try container.decodeIfPresent(Stripe.Shared.InteracPresent.self, forKey: .interacPresent) {
                        self = .interacPresent(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "kakao_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordKakaoPay.self, forKey: .kakaoPay) {
                        self = .kakaoPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "klarna":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordKlarna.self, forKey: .klarna) {
                        self = .klarna(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "konbini":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordKonbini.self, forKey: .konbini) {
                        self = .konbini(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "kr_card":
                    if let value = try container.decodeIfPresent(Stripe.Shared.KrCard.self, forKey: .krCard) {
                        self = .krCard(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "link":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordLink.self, forKey: .link) {
                        self = .link(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "mb_way":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordMbWay.self, forKey: .mbWay) {
                        self = .mbWay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "mobilepay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordMobilepay.self, forKey: .mobilepay) {
                        self = .mobilepay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "momo":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Momo.self, forKey: .momo) {
                        self = .momo(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "multibanco":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordMultibanco.self, forKey: .multibanco)
                    {
                        self = .multibanco(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "naver_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordNaverPay.self, forKey: .naverPay) {
                        self = .naverPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "nz_bank_account":
                    if let value = try container.decodeIfPresent(
                        Stripe.Shared.PaymentMethodDetailsPaymentRecordNzBankAccount.self,
                        forKey: .nzBankAccount
                    ) {
                        self = .nzBankAccount(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "oxxo":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordOxxo.self, forKey: .oxxo) {
                        self = .oxxo(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "p24":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordP24.self, forKey: .p24) {
                        self = .p24(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "pay_by_bank":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordPayByBank.self, forKey: .payByBank) {
                        self = .payByBank(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "payco":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordPayco.self, forKey: .payco) {
                        self = .payco(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "paynow":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordPaynow.self, forKey: .paynow) {
                        self = .paynow(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "paypal":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Paypal.self, forKey: .paypal) {
                        self = .paypal(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "paypay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordPaypay.self, forKey: .paypay) {
                        self = .paypay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "payto":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordPayto.self, forKey: .payto) {
                        self = .payto(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "pix":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordPix.self, forKey: .pix) {
                        self = .pix(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "promptpay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordPromptpay.self, forKey: .promptpay) {
                        self = .promptpay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "revolut_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordRevolutPay.self, forKey: .revolutPay)
                    {
                        self = .revolutPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "samsung_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordSamsungPay.self, forKey: .samsungPay)
                    {
                        self = .samsungPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "satispay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordSatispay.self, forKey: .satispay) {
                        self = .satispay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "scalapay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordScalapay.self, forKey: .scalapay) {
                        self = .scalapay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sepa_credit_transfer":
                    if let value = try container.decodeIfPresent(Stripe.Shared.SepaCreditTransfer.self, forKey: .sepaCreditTransfer) {
                        self = .sepaCreditTransfer(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sepa_debit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordSepaDebit.self, forKey: .sepaDebit) {
                        self = .sepaDebit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sequra":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordSequra.self, forKey: .sequra) {
                        self = .sequra(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sofort":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordSofort.self, forKey: .sofort) {
                        self = .sofort(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "stripe_account":
                    if let value = try container.decodeIfPresent(Stripe.Shared.StripeAccount.self, forKey: .stripeAccount) {
                        self = .stripeAccount(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "sunbit":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordSunbit.self, forKey: .sunbit) {
                        self = .sunbit(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "swish":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordSwish.self, forKey: .swish) {
                        self = .swish(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "twint":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordTwint.self, forKey: .twint) {
                        self = .twint(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "upi":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordUpi.self, forKey: .upi) {
                        self = .upi(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "us_bank_account":
                    if let value = try container.decodeIfPresent(
                        Stripe.Shared.PaymentMethodDetailsPaymentRecordUsBankAccount.self,
                        forKey: .usBankAccount
                    ) {
                        self = .usBankAccount(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "wechat":
                    if let value = try container.decodeIfPresent(Stripe.Shared.Wechat.self, forKey: .wechat) {
                        self = .wechat(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "wechat_pay":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordWechatPay.self, forKey: .wechatPay) {
                        self = .wechatPay(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "zip":
                    if let value = try container.decodeIfPresent(Stripe.Shared.PaymentMethodDetailsPaymentRecordZip.self, forKey: .zip) {
                        self = .zip(value)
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
                case .affirm(let value): try container.encode(value, forKey: .affirm)
                case .afterpayClearpay(let value): try container.encode(value, forKey: .afterpayClearpay)
                case .alipay(let value): try container.encode(value, forKey: .alipay)
                case .alma(let value): try container.encode(value, forKey: .alma)
                case .amazonPay(let value): try container.encode(value, forKey: .amazonPay)
                case .auBecsDebit(let value): try container.encode(value, forKey: .auBecsDebit)
                case .bacsDebit(let value): try container.encode(value, forKey: .bacsDebit)
                case .bancontact(let value): try container.encode(value, forKey: .bancontact)
                case .billie(let value): try container.encode(value, forKey: .billie)
                case .billingDetails(let value): try container.encode(value, forKey: .billingDetails)
                case .bizum(let value): try container.encode(value, forKey: .bizum)
                case .blik(let value): try container.encode(value, forKey: .blik)
                case .boleto(let value): try container.encode(value, forKey: .boleto)
                case .card(let value): try container.encode(value, forKey: .card)
                case .cardPresent(let value): try container.encode(value, forKey: .cardPresent)
                case .cashapp(let value): try container.encode(value, forKey: .cashapp)
                case .crypto(let value): try container.encode(value, forKey: .crypto)
                case .custom(let value): try container.encode(value, forKey: .custom)
                case .customerBalance(let value): try container.encode(value, forKey: .customerBalance)
                case .eps(let value): try container.encode(value, forKey: .eps)
                case .fpx(let value): try container.encode(value, forKey: .fpx)
                case .giropay(let value): try container.encode(value, forKey: .giropay)
                case .grabpay(let value): try container.encode(value, forKey: .grabpay)
                case .ideal(let value): try container.encode(value, forKey: .ideal)
                case .interacPresent(let value): try container.encode(value, forKey: .interacPresent)
                case .kakaoPay(let value): try container.encode(value, forKey: .kakaoPay)
                case .klarna(let value): try container.encode(value, forKey: .klarna)
                case .konbini(let value): try container.encode(value, forKey: .konbini)
                case .krCard(let value): try container.encode(value, forKey: .krCard)
                case .link(let value): try container.encode(value, forKey: .link)
                case .mbWay(let value): try container.encode(value, forKey: .mbWay)
                case .mobilepay(let value): try container.encode(value, forKey: .mobilepay)
                case .momo(let value): try container.encode(value, forKey: .momo)
                case .multibanco(let value): try container.encode(value, forKey: .multibanco)
                case .naverPay(let value): try container.encode(value, forKey: .naverPay)
                case .nzBankAccount(let value): try container.encode(value, forKey: .nzBankAccount)
                case .oxxo(let value): try container.encode(value, forKey: .oxxo)
                case .p24(let value): try container.encode(value, forKey: .p24)
                case .payByBank(let value): try container.encode(value, forKey: .payByBank)
                case .payco(let value): try container.encode(value, forKey: .payco)
                case .paynow(let value): try container.encode(value, forKey: .paynow)
                case .paypal(let value): try container.encode(value, forKey: .paypal)
                case .paypay(let value): try container.encode(value, forKey: .paypay)
                case .payto(let value): try container.encode(value, forKey: .payto)
                case .pix(let value): try container.encode(value, forKey: .pix)
                case .promptpay(let value): try container.encode(value, forKey: .promptpay)
                case .revolutPay(let value): try container.encode(value, forKey: .revolutPay)
                case .samsungPay(let value): try container.encode(value, forKey: .samsungPay)
                case .satispay(let value): try container.encode(value, forKey: .satispay)
                case .scalapay(let value): try container.encode(value, forKey: .scalapay)
                case .sepaCreditTransfer(let value): try container.encode(value, forKey: .sepaCreditTransfer)
                case .sepaDebit(let value): try container.encode(value, forKey: .sepaDebit)
                case .sequra(let value): try container.encode(value, forKey: .sequra)
                case .sofort(let value): try container.encode(value, forKey: .sofort)
                case .stripeAccount(let value): try container.encode(value, forKey: .stripeAccount)
                case .sunbit(let value): try container.encode(value, forKey: .sunbit)
                case .swish(let value): try container.encode(value, forKey: .swish)
                case .twint(let value): try container.encode(value, forKey: .twint)
                case .upi(let value): try container.encode(value, forKey: .upi)
                case .usBankAccount(let value): try container.encode(value, forKey: .usBankAccount)
                case .wechat(let value): try container.encode(value, forKey: .wechat)
                case .wechatPay(let value): try container.encode(value, forKey: .wechatPay)
                case .zip(let value): try container.encode(value, forKey: .zip)
                default: break
                }
            }
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_klarna_details_resource_payer_details_resource_payer_details_address
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKlarnaDetailsResourcePayerDetailsResourcePayerDetailsAddress: Codable,
        Hashable, Sendable
    {
        /// The payer address country.
        public var country: String?

        public init(
            country: String? = nil
        ) {
            self.country = country
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_mobilepay_details_resource_card
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodMobilepayDetailsResourceCard: Codable, Hashable, Sendable {
        /// Brand of the card used in the transaction.
        public var brand: String?
        /// Two-letter ISO code representing the country of the card.
        public var country: String?
        /// Two digit number representing the card's expiration month.
        public var expMonth: Int?
        /// Two digit number representing the card's expiration year.
        public var expYear: Int?
        /// The last 4 digits of the card.
        public var last4: String?

        public init(
            brand: String? = nil,
            country: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            last4: String? = nil
        ) {
            self.brand = brand
            self.country = country
            self.expMonth = expMonth
            self.expYear = expYear
            self.last4 = last4
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_revolut_pay_details_resource_funding
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFunding: Codable, Hashable, Sendable {
        public var card: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFundingResourceFundingCard?
        /// Funding type of the underlying payment method.
        public var `type`: String?

        public init(
            card: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFundingResourceFundingCard? = nil,
            `type`: String? = nil
        ) {
            self.card = card
            self.`type` = `type`
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_revolut_pay_details_resource_funding_resource_funding_card
extension Stripe.Shared {
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFundingResourceFundingCard: Codable, Hashable,
        Sendable
    {
        /// Card brand.
        public var brand: String?
        /// Two-letter ISO code representing the country of the card.
        public var country: String?
        /// Two-digit number representing the card's expiration month.
        public var expMonth: Int?
        /// Four-digit number representing the card's expiration year.
        public var expYear: Int?
        /// Card funding type.
        public var funding: String?
        /// The last four digits of the card.
        public var last4: String?

        public init(
            brand: String? = nil,
            country: String? = nil,
            expMonth: Int? = nil,
            expYear: Int? = nil,
            funding: String? = nil,
            last4: String? = nil
        ) {
            self.brand = brand
            self.country = country
            self.expMonth = expMonth
            self.expYear = expYear
            self.funding = funding
            self.last4 = last4
        }
    }
}

// payments_primitives_payment_records_resource_processor_details_resource_custom_details
extension Stripe.Shared {
    /// Custom processors represent payment processors not modeled directly in the Stripe API.
    public struct PaymentsPrimitivesPaymentRecordsResourceProcessorDetailsResourceCustomDetails: Codable, Hashable, Sendable {
        /// An opaque string for manual reconciliation of this payment, for example a check number or a payment processor ID.
        public var paymentReference: String?

        public init(
            paymentReference: String? = nil
        ) {
            self.paymentReference = paymentReference
        }
    }
}

// payment_method_details_paypal
extension Stripe.Shared {
    public struct Paypal: Codable, Hashable, Sendable {
        /// Two-letter ISO code representing the buyer's country.
        public var country: String?
        /// Owner's email.
        public var payerEmail: String?
        /// PayPal account PayerID.
        public var payerId: String?
        /// Owner's full name.
        public var payerName: String?
        /// The level of protection offered as defined by PayPal Seller Protection for Merchants, for this transaction.
        public var sellerProtection: Stripe.Shared.SellerProtection?
        /// A unique ID generated by PayPal for this transaction.
        public var transactionId: String?

        public init(
            country: String? = nil,
            payerEmail: String? = nil,
            payerId: String? = nil,
            payerName: String? = nil,
            sellerProtection: Stripe.Shared.SellerProtection? = nil,
            transactionId: String? = nil
        ) {
            self.country = country
            self.payerEmail = payerEmail
            self.payerId = payerId
            self.payerName = payerName
            self.sellerProtection = sellerProtection
            self.transactionId = transactionId
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_installment_plan
extension Stripe.Shared {
    public struct Plan: Codable, Hashable, Sendable {
        /// For `fixed_count` installment plans, this is the number of installment payments your customer will make to their.
        public var count: Int?
        /// For `fixed_count` installment plans, this is the interval between installment payments your customer will make to.
        public var interval: String?
        /// Type of installment plan, one of `fixed_count`, `revolving`, or `bonus`.
        public var `type`: Type?

        public init(
            count: Int? = nil,
            interval: String? = nil,
            `type`: Type? = nil
        ) {
            self.count = count
            self.interval = interval
            self.`type` = `type`
        }

        /// Type of installment plan, one of `fixed_count`, `revolving`, or `bonus`.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case bonus
            case fixedCount = "fixed_count"
            case revolving
        }
    }
}

// payments_primitives_payment_records_resource_processor_details
extension Stripe.Shared {
    /// Processor information associated with this payment.
    public struct ProcessorDetails: Codable, Hashable, Sendable {
        public var custom: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceProcessorDetailsResourceCustomDetails?
        /// The processor used for this payment attempt.
        public var `type`: String?

        public init(
            custom: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceProcessorDetailsResourceCustomDetails? = nil,
            `type`: String? = nil
        ) {
            self.custom = custom
            self.`type` = `type`
        }
    }
}

// payment_intent_next_action_cashapp_qr_code
extension Stripe.Shared {
    public struct QrCode: Codable, Hashable, Sendable {
        /// The date (unix timestamp) when the QR code expires.
        public var expiresAt: Date?
        /// The image_url_png string used to render QR code.
        public var imageUrlPng: String?
        /// The image_url_svg string used to render QR code.
        public var imageUrlSvg: String?

        public init(
            expiresAt: Date? = nil,
            imageUrlPng: String? = nil,
            imageUrlSvg: String? = nil
        ) {
            self.expiresAt = expiresAt
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
        }
    }
}

// paypal_seller_protection
extension Stripe.Shared {
    public struct SellerProtection: Codable, Hashable, Sendable {
        /// An array of conditions that are covered for the transaction, if applicable.
        public var disputeCategories: [DisputeCategories]?
        /// Indicates whether the transaction is eligible for PayPal's seller protection.
        public var status: Status?

        public init(
            disputeCategories: [DisputeCategories]? = nil,
            status: Status? = nil
        ) {
            self.disputeCategories = disputeCategories
            self.status = status
        }

        public enum DisputeCategories: String, Codable, Hashable, Sendable {
            case fraudulent
            case productNotReceived = "product_not_received"
        }

        /// Indicates whether the transaction is eligible for PayPal's seller protection.
        public enum Status: String, Codable, Hashable, Sendable {
            case eligible
            case notEligible = "not_eligible"
            case partiallyEligible = "partially_eligible"
        }
    }
}

// payment_method_details_sepa_credit_transfer
extension Stripe.Shared {
    public struct SepaCreditTransfer: Codable, Hashable, Sendable {
        /// Name of the bank associated with the bank account.
        public var bankName: String?
        /// Bank Identifier Code of the bank associated with the bank account.
        public var bic: String?
        /// IBAN of the bank account to transfer funds to.
        public var iban: String?

        public init(
            bankName: String? = nil,
            bic: String? = nil,
            iban: String? = nil
        ) {
            self.bankName = bankName
            self.bic = bic
            self.iban = iban
        }
    }
}

// payments_primitives_payment_records_resource_shipping_details
extension Stripe.Shared {
    /// The customer's shipping information associated with this payment.
    public struct ShippingDetails: Codable, Hashable, Sendable {
        public var address: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceAddress?
        /// The shipping recipient's name.
        public var name: String?
        /// The shipping recipient's phone number.
        public var phone: String?

        public init(
            address: Stripe.Shared.PaymentsPrimitivesPaymentRecordsResourceAddress? = nil,
            name: String? = nil,
            phone: String? = nil
        ) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

// payments_primitives_payment_records_resource_payment_method_konbini_details_resource_store
extension Stripe.Shared {
    public struct Store: Codable, Hashable, Sendable {
        /// The name of the convenience store chain where the payment was completed.
        public var chain: Chain?

        public init(
            chain: Chain? = nil
        ) {
            self.chain = chain
        }

        /// The name of the convenience store chain where the payment was completed.
        public enum Chain: String, Codable, Hashable, Sendable {
            case familymart
            case lawson
            case ministop
            case seicomart
        }
    }
}

// payment_method_details_stripe_account
extension Stripe.Shared {
    public struct StripeAccount: Codable, Hashable, Sendable {
        public init() {}
    }
}

// payments_primitives_payment_records_resource_payment_method_card_details_resource_three_d_secure
extension Stripe.Shared {
    public struct ThreeDSecure: Codable, Hashable, Sendable {
        /// For authenticated transactions: Indicates how the issuing bank authenticated the customer.
        public var authenticationFlow: AuthenticationFlow?
        /// The Electronic Commerce Indicator (ECI).
        public var electronicCommerceIndicator: ElectronicCommerceIndicator?
        /// The exemption requested via 3DS and accepted by the issuer at authentication time.
        public var exemptionIndicator: ExemptionIndicator?
        /// Whether Stripe requested the value of `exemption_indicator` in the transaction.
        public var exemptionIndicatorApplied: Bool?
        /// Indicates the outcome of 3D Secure authentication.
        public var result: Result?
        /// Additional information about why 3D Secure succeeded or failed, based on the `result`.
        public var resultReason: ResultReason?
        /// The version of 3D Secure that was used.
        public var version: Version?

        public init(
            authenticationFlow: AuthenticationFlow? = nil,
            electronicCommerceIndicator: ElectronicCommerceIndicator? = nil,
            exemptionIndicator: ExemptionIndicator? = nil,
            exemptionIndicatorApplied: Bool? = nil,
            result: Result? = nil,
            resultReason: ResultReason? = nil,
            version: Version? = nil
        ) {
            self.authenticationFlow = authenticationFlow
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.exemptionIndicator = exemptionIndicator
            self.exemptionIndicatorApplied = exemptionIndicatorApplied
            self.result = result
            self.resultReason = resultReason
            self.version = version
        }

        /// For authenticated transactions: Indicates how the issuing bank authenticated the customer.
        public enum AuthenticationFlow: String, Codable, Hashable, Sendable {
            case challenge
            case frictionless
        }

        /// The Electronic Commerce Indicator (ECI).
        public enum ElectronicCommerceIndicator: String, Codable, Hashable, Sendable {
            case value01 = "01"
            case value02 = "02"
            case value03 = "03"
            case value04 = "04"
            case value05 = "05"
            case value06 = "06"
            case value07 = "07"
        }

        /// The exemption requested via 3DS and accepted by the issuer at authentication time.
        public enum ExemptionIndicator: String, Codable, Hashable, Sendable {
            case lowRisk = "low_risk"
            case none
        }

        /// Indicates the outcome of 3D Secure authentication.
        public enum Result: String, Codable, Hashable, Sendable {
            case attemptAcknowledged = "attempt_acknowledged"
            case authenticated
            case dataShareOnly = "data_share_only"
            case exempted
            case failed
            case notSupported = "not_supported"
            case processingError = "processing_error"
        }

        /// Additional information about why 3D Secure succeeded or failed, based on the `result`.
        public enum ResultReason: String, Codable, Hashable, Sendable {
            case abandoned
            case bypassed
            case canceled
            case cardNotEnrolled = "card_not_enrolled"
            case networkNotSupported = "network_not_supported"
            case protocolError = "protocol_error"
            case rejected
        }

        /// The version of 3D Secure that was used.
        public enum Version: String, Codable, Hashable, Sendable {
            case value1_0_2 = "1.0.2"
            case value2_1_0 = "2.1.0"
            case value2_2_0 = "2.2.0"
            case value2_3_0 = "2.3.0"
            case value2_3_1 = "2.3.1"
        }
    }
}

// payment_intent_next_action_upi_handle_redirect_or_display_qr_code
extension Stripe.Shared {
    public struct UpiHandleRedirectOrDisplayQrCode: Codable, Hashable, Sendable {
        /// The URL to the hosted UPI instructions page, which allows customers to view the QR code.
        public var hostedInstructionsUrl: String?
        public var qrCode: Stripe.Shared.PaymentIntentNextActionUpiqrCode?

        public init(
            hostedInstructionsUrl: String? = nil,
            qrCode: Stripe.Shared.PaymentIntentNextActionUpiqrCode? = nil
        ) {
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.qrCode = qrCode
        }
    }
}

// payment_method_details_wechat
extension Stripe.Shared {
    public struct Wechat: Codable, Hashable, Sendable {
        public init() {}
    }
}
