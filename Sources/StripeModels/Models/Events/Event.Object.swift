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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe.Events.Event {
    /// The object an event carries, told apart by its `object` value.
    ///
    /// `indirect` keeps the payload off the stack: the largest resources are kilobytes wide, and
    /// musl gives a thread 128 KiB. The decoder is split into small groups for the same reason.
    public indirect enum Object: Codable, Hashable, Sendable {
        case unknown(type: String)
        case account(Stripe.Connect.Account)
        case application(Stripe.Connect.Application)
        case applicationFee(Stripe.Connect.Application.Fee)
        case appsInstall(Stripe.Connect.AppInstall)
        case balance(Stripe.Balance)
        case balanceSettings(Stripe.BalanceSettings)
        case bankAccount(BankAccount)
        case billingAlertTriggered(Stripe.Billing.AlertTriggered)
        case billingCreditBalanceTransaction(Stripe.Billing.Credit.Balance.Transaction)
        case billingCreditGrant(Stripe.Billing.Credit.Grant)
        case billingMeter(Stripe.Billing.Meter)
        case billingPortalConfiguration(Stripe.Billing.Customer.Portal.Configuration)
        case billingPortalSession(Stripe.Billing.Customer.Portal.Session)
        case capability(Stripe.Connect.Capability)
        case card(Card)
        case cashBalance(Stripe.Customers.CustomerCashBalance)
        case charge(Stripe.Charges.Charge)
        case checkoutSession(Stripe.Checkout.Session)
        case climateOrder(Stripe.Climate.Order)
        case climateProduct(Stripe.Climate.Product)
        case coupon(Stripe.Products.Coupon)
        case creditNote(Stripe.Billing.Credit.Note)
        case customer(Stripe.Customers.Customer)
        case customerCashBalanceTransaction(Stripe.Customers.CashBalanceTransaction)
        case discount(Stripe.Products.Discount)
        case dispute(Stripe.Disputes.Dispute)
        case entitlementsActiveEntitlementSummary(Stripe.Entitlements.ActiveEntitlementSummary)
        case feeRefund(Stripe.Connect.Application.Fee.Refund)
        case file(Stripe.Files.File)
        case financialConnectionsAccount(FinancialConnections.Account)
        case financialConnectionsAuthorization(FinancialConnections.Authorization)
        case identityVerificationSession(VerificationSession)
        case invoice(Stripe.Billing.Invoice)
        case invoicePayment(Stripe.Billing.Invoice.Payment)
        case invoiceitem(Stripe.Billing.Invoice.Item)
        case issuingAuthorization(Authorization)
        case issuingCard(IssuingCard)
        case issuingCardholder(Cardholder)
        case issuingDispute(IssuingDispute)
        case issuingPersonalizationDesign(Stripe.Issuing.PersonalizationDesign)
        case issuingToken(Stripe.Issuing.Token)
        case issuingTransaction(Transaction)
        case mandate(Stripe.Mandates.Mandate)
        case paymentIntent(Stripe.PaymentIntents.PaymentIntent)
        case paymentLink(Stripe.PaymentLink)
        case paymentMethod(Stripe.PaymentMethods.PaymentMethod)
        case payout(Stripe.Payouts.Payout)
        case person(Stripe.Connect.Person)
        case plan(Stripe.Billing.Plan)
        case price(Stripe.Products.Price)
        case product(Stripe.Products.Product)
        case promotionCode(Promotion.Code)
        case quote(Stripe.Billing.Quote)
        case radarEarlyFraudWarning(Stripe.Fraud.EarlyFraudWarnings.EarlyFraudWarning)
        case refund(Stripe.Refunds.Refund)
        case reportingReportRun(ReportRun)
        case reportingReportType(ReportType)
        case reserveHold(Stripe.Reserve.Hold)
        case reservePlan(Stripe.Reserve.Plan)
        case reserveRelease(Stripe.Reserve.Release)
        case review(Stripe.Fraud.Reviews.Review)
        case scheduledQueryRun(ScheduledQueryRun)
        case setupIntent(Stripe.Setup.Intent)
        case source(Source)
        case sourceMandateNotification(SourceMandateNotification)
        case sourceTransaction(Stripe.SourceTransaction)
        case subscription(Stripe.Billing.Subscription)
        case subscriptionSchedule(Stripe.Billing.Subscription.Schedule)
        case taxSettings(Stripe.Tax.Settings)
        case taxId(Stripe.Tax.ID)
        case taxRate(Stripe.Tax.Rate)
        case terminalReader(Stripe.Terminal.Readers.Reader)
        case testHelpersTestClock(Stripe.Billing.TestClocks.TestClock)
        case threeDSecureAuthentication(Stripe.ThreeDSecure.Authentication)
        case topup(Stripe.Connect.TopUp)
        case transfer(Stripe.Connect.Transfer)
        case treasuryCreditReversal(Stripe.Treasury.CreditReversal)
        case treasuryDebitReversal(Stripe.Treasury.DebitReversal)
        case treasuryFinancialAccount(Stripe.Treasury.FinancialAccount)
        case treasuryInboundTransfer(Stripe.Treasury.InboundTransfer)
        case treasuryOutboundPayment(Stripe.Treasury.OutboundPayment)
        case treasuryOutboundTransfer(Stripe.Treasury.OutboundTransfer)
        case treasuryReceivedCredit(Stripe.Treasury.ReceivedCredit)
        case treasuryReceivedDebit(Stripe.Treasury.ReceivedDebit)

        private enum CodingKeys: String, CodingKey {
            case object
        }

        public init(from decoder: any Decoder) throws {
            let object = try decoder.container(keyedBy: CodingKeys.self).decode(String.self, forKey: .object)
            if let value = try Self.decodeGroup0(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup1(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup2(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup3(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup4(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup5(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup6(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup7(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup8(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup9(object, decoder) {
                self = value
                return
            }
            if let value = try Self.decodeGroup10(object, decoder) {
                self = value
                return
            }
            self = .unknown(type: object)
        }

        @inline(never)
        private static func decodeGroup0(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "account": return .account(try Stripe.Connect.Account(from: decoder))
            case "application": return .application(try Stripe.Connect.Application(from: decoder))
            case "application_fee": return .applicationFee(try Stripe.Connect.Application.Fee(from: decoder))
            case "apps.install": return .appsInstall(try Stripe.Connect.AppInstall(from: decoder))
            case "balance": return .balance(try Stripe.Balance(from: decoder))
            case "balance_settings": return .balanceSettings(try Stripe.BalanceSettings(from: decoder))
            case "bank_account": return .bankAccount(try BankAccount(from: decoder))
            case "billing.alert_triggered": return .billingAlertTriggered(try Stripe.Billing.AlertTriggered(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup1(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "billing.credit_balance_transaction":
                return .billingCreditBalanceTransaction(try Stripe.Billing.Credit.Balance.Transaction(from: decoder))
            case "billing.credit_grant": return .billingCreditGrant(try Stripe.Billing.Credit.Grant(from: decoder))
            case "billing.meter": return .billingMeter(try Stripe.Billing.Meter(from: decoder))
            case "billing_portal.configuration": return .billingPortalConfiguration(try Stripe.Billing.Customer.Portal.Configuration(from: decoder))
            case "billing_portal.session": return .billingPortalSession(try Stripe.Billing.Customer.Portal.Session(from: decoder))
            case "capability": return .capability(try Stripe.Connect.Capability(from: decoder))
            case "card": return .card(try Card(from: decoder))
            case "cash_balance": return .cashBalance(try Stripe.Customers.CustomerCashBalance(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup2(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "charge": return .charge(try Stripe.Charges.Charge(from: decoder))
            case "checkout.session": return .checkoutSession(try Stripe.Checkout.Session(from: decoder))
            case "climate.order": return .climateOrder(try Stripe.Climate.Order(from: decoder))
            case "climate.product": return .climateProduct(try Stripe.Climate.Product(from: decoder))
            case "coupon": return .coupon(try Stripe.Products.Coupon(from: decoder))
            case "credit_note": return .creditNote(try Stripe.Billing.Credit.Note(from: decoder))
            case "customer": return .customer(try Stripe.Customers.Customer(from: decoder))
            case "customer_cash_balance_transaction":
                return .customerCashBalanceTransaction(try Stripe.Customers.CashBalanceTransaction(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup3(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "discount": return .discount(try Stripe.Products.Discount(from: decoder))
            case "dispute": return .dispute(try Stripe.Disputes.Dispute(from: decoder))
            case "entitlements.active_entitlement_summary":
                return .entitlementsActiveEntitlementSummary(try Stripe.Entitlements.ActiveEntitlementSummary(from: decoder))
            case "fee_refund": return .feeRefund(try Stripe.Connect.Application.Fee.Refund(from: decoder))
            case "file": return .file(try Stripe.Files.File(from: decoder))
            case "financial_connections.account": return .financialConnectionsAccount(try FinancialConnections.Account(from: decoder))
            case "financial_connections.authorization":
                return .financialConnectionsAuthorization(try FinancialConnections.Authorization(from: decoder))
            case "identity.verification_session": return .identityVerificationSession(try VerificationSession(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup4(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "invoice": return .invoice(try Stripe.Billing.Invoice(from: decoder))
            case "invoice_payment": return .invoicePayment(try Stripe.Billing.Invoice.Payment(from: decoder))
            case "invoiceitem": return .invoiceitem(try Stripe.Billing.Invoice.Item(from: decoder))
            case "issuing.authorization": return .issuingAuthorization(try Authorization(from: decoder))
            case "issuing.card": return .issuingCard(try IssuingCard(from: decoder))
            case "issuing.cardholder": return .issuingCardholder(try Cardholder(from: decoder))
            case "issuing.dispute": return .issuingDispute(try IssuingDispute(from: decoder))
            case "issuing.personalization_design": return .issuingPersonalizationDesign(try Stripe.Issuing.PersonalizationDesign(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup5(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "issuing.token": return .issuingToken(try Stripe.Issuing.Token(from: decoder))
            case "issuing.transaction": return .issuingTransaction(try Transaction(from: decoder))
            case "mandate": return .mandate(try Stripe.Mandates.Mandate(from: decoder))
            case "payment_intent": return .paymentIntent(try Stripe.PaymentIntents.PaymentIntent(from: decoder))
            case "payment_link": return .paymentLink(try Stripe.PaymentLink(from: decoder))
            case "payment_method": return .paymentMethod(try Stripe.PaymentMethods.PaymentMethod(from: decoder))
            case "payout": return .payout(try Stripe.Payouts.Payout(from: decoder))
            case "person": return .person(try Stripe.Connect.Person(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup6(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "plan": return .plan(try Stripe.Billing.Plan(from: decoder))
            case "price": return .price(try Stripe.Products.Price(from: decoder))
            case "product": return .product(try Stripe.Products.Product(from: decoder))
            case "promotion_code": return .promotionCode(try Promotion.Code(from: decoder))
            case "quote": return .quote(try Stripe.Billing.Quote(from: decoder))
            case "radar.early_fraud_warning": return .radarEarlyFraudWarning(try Stripe.Fraud.EarlyFraudWarnings.EarlyFraudWarning(from: decoder))
            case "refund": return .refund(try Stripe.Refunds.Refund(from: decoder))
            case "reporting.report_run": return .reportingReportRun(try ReportRun(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup7(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "reporting.report_type": return .reportingReportType(try ReportType(from: decoder))
            case "reserve.hold": return .reserveHold(try Stripe.Reserve.Hold(from: decoder))
            case "reserve.plan": return .reservePlan(try Stripe.Reserve.Plan(from: decoder))
            case "reserve.release": return .reserveRelease(try Stripe.Reserve.Release(from: decoder))
            case "review": return .review(try Stripe.Fraud.Reviews.Review(from: decoder))
            case "scheduled_query_run": return .scheduledQueryRun(try ScheduledQueryRun(from: decoder))
            case "setup_intent": return .setupIntent(try Stripe.Setup.Intent(from: decoder))
            case "source": return .source(try Source(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup8(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "source_mandate_notification": return .sourceMandateNotification(try SourceMandateNotification(from: decoder))
            case "source_transaction": return .sourceTransaction(try Stripe.SourceTransaction(from: decoder))
            case "subscription": return .subscription(try Stripe.Billing.Subscription(from: decoder))
            case "subscription_schedule": return .subscriptionSchedule(try Stripe.Billing.Subscription.Schedule(from: decoder))
            case "tax.settings": return .taxSettings(try Stripe.Tax.Settings(from: decoder))
            case "tax_id": return .taxId(try Stripe.Tax.ID(from: decoder))
            case "tax_rate": return .taxRate(try Stripe.Tax.Rate(from: decoder))
            case "terminal.reader": return .terminalReader(try Stripe.Terminal.Readers.Reader(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup9(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "test_helpers.test_clock": return .testHelpersTestClock(try Stripe.Billing.TestClocks.TestClock(from: decoder))
            case "three_d_secure.authentication": return .threeDSecureAuthentication(try Stripe.ThreeDSecure.Authentication(from: decoder))
            case "topup": return .topup(try Stripe.Connect.TopUp(from: decoder))
            case "transfer": return .transfer(try Stripe.Connect.Transfer(from: decoder))
            case "treasury.credit_reversal": return .treasuryCreditReversal(try Stripe.Treasury.CreditReversal(from: decoder))
            case "treasury.debit_reversal": return .treasuryDebitReversal(try Stripe.Treasury.DebitReversal(from: decoder))
            case "treasury.financial_account": return .treasuryFinancialAccount(try Stripe.Treasury.FinancialAccount(from: decoder))
            case "treasury.inbound_transfer": return .treasuryInboundTransfer(try Stripe.Treasury.InboundTransfer(from: decoder))
            default: return nil
            }
        }

        @inline(never)
        private static func decodeGroup10(_ object: String, _ decoder: any Decoder) throws -> Object? {
            switch object {
            case "treasury.outbound_payment": return .treasuryOutboundPayment(try Stripe.Treasury.OutboundPayment(from: decoder))
            case "treasury.outbound_transfer": return .treasuryOutboundTransfer(try Stripe.Treasury.OutboundTransfer(from: decoder))
            case "treasury.received_credit": return .treasuryReceivedCredit(try Stripe.Treasury.ReceivedCredit(from: decoder))
            case "treasury.received_debit": return .treasuryReceivedDebit(try Stripe.Treasury.ReceivedDebit(from: decoder))
            default: return nil
            }
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .account(let value): try value.encode(to: encoder)
            case .application(let value): try value.encode(to: encoder)
            case .applicationFee(let value): try value.encode(to: encoder)
            case .appsInstall(let value): try value.encode(to: encoder)
            case .balance(let value): try value.encode(to: encoder)
            case .balanceSettings(let value): try value.encode(to: encoder)
            case .bankAccount(let value): try value.encode(to: encoder)
            case .billingAlertTriggered(let value): try value.encode(to: encoder)
            case .billingCreditBalanceTransaction(let value): try value.encode(to: encoder)
            case .billingCreditGrant(let value): try value.encode(to: encoder)
            case .billingMeter(let value): try value.encode(to: encoder)
            case .billingPortalConfiguration(let value): try value.encode(to: encoder)
            case .billingPortalSession(let value): try value.encode(to: encoder)
            case .capability(let value): try value.encode(to: encoder)
            case .card(let value): try value.encode(to: encoder)
            case .cashBalance(let value): try value.encode(to: encoder)
            case .charge(let value): try value.encode(to: encoder)
            case .checkoutSession(let value): try value.encode(to: encoder)
            case .climateOrder(let value): try value.encode(to: encoder)
            case .climateProduct(let value): try value.encode(to: encoder)
            case .coupon(let value): try value.encode(to: encoder)
            case .creditNote(let value): try value.encode(to: encoder)
            case .customer(let value): try value.encode(to: encoder)
            case .customerCashBalanceTransaction(let value): try value.encode(to: encoder)
            case .discount(let value): try value.encode(to: encoder)
            case .dispute(let value): try value.encode(to: encoder)
            case .entitlementsActiveEntitlementSummary(let value): try value.encode(to: encoder)
            case .feeRefund(let value): try value.encode(to: encoder)
            case .file(let value): try value.encode(to: encoder)
            case .financialConnectionsAccount(let value): try value.encode(to: encoder)
            case .financialConnectionsAuthorization(let value): try value.encode(to: encoder)
            case .identityVerificationSession(let value): try value.encode(to: encoder)
            case .invoice(let value): try value.encode(to: encoder)
            case .invoicePayment(let value): try value.encode(to: encoder)
            case .invoiceitem(let value): try value.encode(to: encoder)
            case .issuingAuthorization(let value): try value.encode(to: encoder)
            case .issuingCard(let value): try value.encode(to: encoder)
            case .issuingCardholder(let value): try value.encode(to: encoder)
            case .issuingDispute(let value): try value.encode(to: encoder)
            case .issuingPersonalizationDesign(let value): try value.encode(to: encoder)
            case .issuingToken(let value): try value.encode(to: encoder)
            case .issuingTransaction(let value): try value.encode(to: encoder)
            case .mandate(let value): try value.encode(to: encoder)
            case .paymentIntent(let value): try value.encode(to: encoder)
            case .paymentLink(let value): try value.encode(to: encoder)
            case .paymentMethod(let value): try value.encode(to: encoder)
            case .payout(let value): try value.encode(to: encoder)
            case .person(let value): try value.encode(to: encoder)
            case .plan(let value): try value.encode(to: encoder)
            case .price(let value): try value.encode(to: encoder)
            case .product(let value): try value.encode(to: encoder)
            case .promotionCode(let value): try value.encode(to: encoder)
            case .quote(let value): try value.encode(to: encoder)
            case .radarEarlyFraudWarning(let value): try value.encode(to: encoder)
            case .refund(let value): try value.encode(to: encoder)
            case .reportingReportRun(let value): try value.encode(to: encoder)
            case .reportingReportType(let value): try value.encode(to: encoder)
            case .reserveHold(let value): try value.encode(to: encoder)
            case .reservePlan(let value): try value.encode(to: encoder)
            case .reserveRelease(let value): try value.encode(to: encoder)
            case .review(let value): try value.encode(to: encoder)
            case .scheduledQueryRun(let value): try value.encode(to: encoder)
            case .setupIntent(let value): try value.encode(to: encoder)
            case .source(let value): try value.encode(to: encoder)
            case .sourceMandateNotification(let value): try value.encode(to: encoder)
            case .sourceTransaction(let value): try value.encode(to: encoder)
            case .subscription(let value): try value.encode(to: encoder)
            case .subscriptionSchedule(let value): try value.encode(to: encoder)
            case .taxSettings(let value): try value.encode(to: encoder)
            case .taxId(let value): try value.encode(to: encoder)
            case .taxRate(let value): try value.encode(to: encoder)
            case .terminalReader(let value): try value.encode(to: encoder)
            case .testHelpersTestClock(let value): try value.encode(to: encoder)
            case .threeDSecureAuthentication(let value): try value.encode(to: encoder)
            case .topup(let value): try value.encode(to: encoder)
            case .transfer(let value): try value.encode(to: encoder)
            case .treasuryCreditReversal(let value): try value.encode(to: encoder)
            case .treasuryDebitReversal(let value): try value.encode(to: encoder)
            case .treasuryFinancialAccount(let value): try value.encode(to: encoder)
            case .treasuryInboundTransfer(let value): try value.encode(to: encoder)
            case .treasuryOutboundPayment(let value): try value.encode(to: encoder)
            case .treasuryOutboundTransfer(let value): try value.encode(to: encoder)
            case .treasuryReceivedCredit(let value): try value.encode(to: encoder)
            case .treasuryReceivedDebit(let value): try value.encode(to: encoder)
            case .unknown(let type):
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(type, forKey: .object)
            }
        }
    }
}
