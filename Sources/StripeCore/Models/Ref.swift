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

extension Stripe {
    /// A placeholder for each resource Stripe documents.
    ///
    /// The module that models a resource conforms its placeholder to
    /// ``Stripe/ResourceReference``; see ``Stripe/Resource``.
    public enum Ref {
        public enum Account {}
        public enum AccountLink {}
        public enum AccountSession {}
        public enum ApplePayDomain {}
        public enum Application {}
        public enum ApplicationFee {}
        public enum AppsInstall {}
        public enum AppsSecret {}
        public enum Balance {}
        public enum BalanceSettings {}
        public enum BalanceTransaction {}
        public enum BalanceTransactionSource {}
        public enum BankAccount {}
        public enum BillingAlert {}
        public enum BillingAlertTriggered {}
        public enum BillingCreditBalanceSummary {}
        public enum BillingCreditBalanceTransaction {}
        public enum BillingCreditGrant {}
        public enum BillingFeedbackOption {}
        public enum BillingMeter {}
        public enum BillingMeterEvent {}
        public enum BillingMeterEventAdjustment {}
        public enum BillingMeterEventSummary {}
        public enum BillingPortalConfiguration {}
        public enum BillingPortalSession {}
        public enum Capability {}
        public enum Card {}
        public enum CashBalance {}
        public enum Charge {}
        public enum CheckoutSession {}
        public enum ClimateOrder {}
        public enum ClimateProduct {}
        public enum ClimateSupplier {}
        public enum ConfirmationToken {}
        public enum ConnectCollectionTransfer {}
        public enum CountrySpec {}
        public enum Coupon {}
        public enum CreditNote {}
        public enum CreditNoteLineItem {}
        public enum Customer {}
        public enum CustomerBalanceTransaction {}
        public enum CustomerCashBalanceTransaction {}
        public enum CustomerSession {}
        public enum DeletedExternalAccount {}
        public enum Discount {}
        public enum Dispute {}
        public enum EntitlementsActiveEntitlement {}
        public enum EntitlementsActiveEntitlementSummary {}
        public enum EntitlementsFeature {}
        public enum EphemeralKey {}
        public enum ExchangeRate {}
        public enum ExternalAccount {}
        public enum FeeRefund {}
        public enum File {}
        public enum FileLink {}
        public enum FinancialConnectionsAccount {}
        public enum FinancialConnectionsAccountOwner {}
        public enum FinancialConnectionsAuthorization {}
        public enum FinancialConnectionsSession {}
        public enum FinancialConnectionsTransaction {}
        public enum ForwardingRequest {}
        public enum FundingInstructions {}
        public enum IdentityVerificationReport {}
        public enum IdentityVerificationSession {}
        public enum Invoice {}
        public enum InvoicePayment {}
        public enum InvoiceRenderingTemplate {}
        public enum Invoiceitem {}
        public enum IssuingAuthorization {}
        public enum IssuingCard {}
        public enum IssuingCardholder {}
        public enum IssuingDispute {}
        public enum IssuingPersonalizationDesign {}
        public enum IssuingPhysicalBundle {}
        public enum IssuingToken {}
        public enum IssuingTransaction {}
        public enum Item {}
        public enum LineItem {}
        public enum LoginLink {}
        public enum Mandate {}
        public enum PaymentAttemptRecord {}
        public enum PaymentIntent {}
        public enum PaymentLink {}
        public enum PaymentMethod {}
        public enum PaymentMethodConfiguration {}
        public enum PaymentMethodDomain {}
        public enum PaymentRecord {}
        public enum PaymentSource {}
        public enum Payout {}
        public enum Person {}
        public enum Plan {}
        public enum Price {}
        public enum Product {}
        public enum ProductCatalogTrialOffer {}
        public enum ProductFeature {}
        public enum PromotionCode {}
        public enum Quote {}
        public enum RadarEarlyFraudWarning {}
        public enum RadarPaymentEvaluation {}
        public enum RadarValueList {}
        public enum RadarValueListItem {}
        public enum Refund {}
        public enum ReportingReportRun {}
        public enum ReportingReportType {}
        public enum ReserveHold {}
        public enum ReservePlan {}
        public enum ReserveRelease {}
        public enum ReserveTransaction {}
        public enum Review {}
        public enum ScheduledQueryRun {}
        public enum SetupAttempt {}
        public enum SetupIntent {}
        public enum ShippingRate {}
        public enum Source {}
        public enum SourceMandateNotification {}
        public enum SourceTransaction {}
        public enum Subscription {}
        public enum SubscriptionItem {}
        public enum SubscriptionSchedule {}
        public enum TaxAssociation {}
        public enum TaxCalculation {}
        public enum TaxCalculationLineItem {}
        public enum TaxCode {}
        public enum TaxDeductedAtSource {}
        public enum TaxId {}
        public enum TaxLocation {}
        public enum TaxRate {}
        public enum TaxRegistration {}
        public enum TaxSettings {}
        public enum TaxTransaction {}
        public enum TaxTransactionLineItem {}
        public enum TerminalConfiguration {}
        public enum TerminalConnectionToken {}
        public enum TerminalLocation {}
        public enum TerminalOnboardingLink {}
        public enum TerminalReader {}
        public enum TestHelpersTestClock {}
        public enum ThreeDSecureAuthentication {}
        public enum Token {}
        public enum Topup {}
        public enum Transfer {}
        public enum TransferReversal {}
        public enum TreasuryCreditReversal {}
        public enum TreasuryDebitReversal {}
        public enum TreasuryFinancialAccount {}
        public enum TreasuryFinancialAccountFeatures {}
        public enum TreasuryInboundTransfer {}
        public enum TreasuryOutboundPayment {}
        public enum TreasuryOutboundTransfer {}
        public enum TreasuryReceivedCredit {}
        public enum TreasuryReceivedDebit {}
        public enum TreasuryTransaction {}
        public enum TreasuryTransactionEntry {}
        public enum WebhookEndpoint {}
    }
}

extension Stripe.Ref {
    /// The placeholder for the resource whose `object` is `name`.
    package static func named(_ name: String) -> Any.Type? {
        switch name {
        case "account": Account.self
        case "account_link": AccountLink.self
        case "account_session": AccountSession.self
        case "apple_pay_domain": ApplePayDomain.self
        case "application": Application.self
        case "application_fee": ApplicationFee.self
        case "apps.install": AppsInstall.self
        case "apps.secret": AppsSecret.self
        case "balance": Balance.self
        case "balance_settings": BalanceSettings.self
        case "balance_transaction": BalanceTransaction.self
        case "bank_account": BankAccount.self
        case "billing.alert": BillingAlert.self
        case "billing.alert_triggered": BillingAlertTriggered.self
        case "billing.credit_balance_summary": BillingCreditBalanceSummary.self
        case "billing.credit_balance_transaction": BillingCreditBalanceTransaction.self
        case "billing.credit_grant": BillingCreditGrant.self
        case "billing.feedback_option": BillingFeedbackOption.self
        case "billing.meter": BillingMeter.self
        case "billing.meter_event": BillingMeterEvent.self
        case "billing.meter_event_adjustment": BillingMeterEventAdjustment.self
        case "billing.meter_event_summary": BillingMeterEventSummary.self
        case "billing_portal.configuration": BillingPortalConfiguration.self
        case "billing_portal.session": BillingPortalSession.self
        case "capability": Capability.self
        case "card": Card.self
        case "cash_balance": CashBalance.self
        case "charge": Charge.self
        case "checkout.session": CheckoutSession.self
        case "climate.order": ClimateOrder.self
        case "climate.product": ClimateProduct.self
        case "climate.supplier": ClimateSupplier.self
        case "confirmation_token": ConfirmationToken.self
        case "connect_collection_transfer": ConnectCollectionTransfer.self
        case "country_spec": CountrySpec.self
        case "coupon": Coupon.self
        case "credit_note": CreditNote.self
        case "credit_note_line_item": CreditNoteLineItem.self
        case "customer": Customer.self
        case "customer_balance_transaction": CustomerBalanceTransaction.self
        case "customer_cash_balance_transaction": CustomerCashBalanceTransaction.self
        case "customer_session": CustomerSession.self
        case "discount": Discount.self
        case "dispute": Dispute.self
        case "entitlements.active_entitlement": EntitlementsActiveEntitlement.self
        case "entitlements.active_entitlement_summary": EntitlementsActiveEntitlementSummary.self
        case "entitlements.feature": EntitlementsFeature.self
        case "ephemeral_key": EphemeralKey.self
        case "exchange_rate": ExchangeRate.self
        case "fee_refund": FeeRefund.self
        case "file": File.self
        case "file_link": FileLink.self
        case "financial_connections.account": FinancialConnectionsAccount.self
        case "financial_connections.account_owner": FinancialConnectionsAccountOwner.self
        case "financial_connections.authorization": FinancialConnectionsAuthorization.self
        case "financial_connections.session": FinancialConnectionsSession.self
        case "financial_connections.transaction": FinancialConnectionsTransaction.self
        case "forwarding.request": ForwardingRequest.self
        case "funding_instructions": FundingInstructions.self
        case "identity.verification_report": IdentityVerificationReport.self
        case "identity.verification_session": IdentityVerificationSession.self
        case "invoice": Invoice.self
        case "invoice_payment": InvoicePayment.self
        case "invoice_rendering_template": InvoiceRenderingTemplate.self
        case "invoiceitem": Invoiceitem.self
        case "issuing.authorization": IssuingAuthorization.self
        case "issuing.card": IssuingCard.self
        case "issuing.cardholder": IssuingCardholder.self
        case "issuing.dispute": IssuingDispute.self
        case "issuing.personalization_design": IssuingPersonalizationDesign.self
        case "issuing.physical_bundle": IssuingPhysicalBundle.self
        case "issuing.token": IssuingToken.self
        case "issuing.transaction": IssuingTransaction.self
        case "item": Item.self
        case "line_item": LineItem.self
        case "login_link": LoginLink.self
        case "mandate": Mandate.self
        case "payment_attempt_record": PaymentAttemptRecord.self
        case "payment_intent": PaymentIntent.self
        case "payment_link": PaymentLink.self
        case "payment_method": PaymentMethod.self
        case "payment_method_configuration": PaymentMethodConfiguration.self
        case "payment_method_domain": PaymentMethodDomain.self
        case "payment_record": PaymentRecord.self
        case "payout": Payout.self
        case "person": Person.self
        case "plan": Plan.self
        case "price": Price.self
        case "product": Product.self
        case "product_catalog.trial_offer": ProductCatalogTrialOffer.self
        case "product_feature": ProductFeature.self
        case "promotion_code": PromotionCode.self
        case "quote": Quote.self
        case "radar.early_fraud_warning": RadarEarlyFraudWarning.self
        case "radar.payment_evaluation": RadarPaymentEvaluation.self
        case "radar.value_list": RadarValueList.self
        case "radar.value_list_item": RadarValueListItem.self
        case "refund": Refund.self
        case "reporting.report_run": ReportingReportRun.self
        case "reporting.report_type": ReportingReportType.self
        case "reserve.hold": ReserveHold.self
        case "reserve.plan": ReservePlan.self
        case "reserve.release": ReserveRelease.self
        case "reserve_transaction": ReserveTransaction.self
        case "review": Review.self
        case "scheduled_query_run": ScheduledQueryRun.self
        case "setup_attempt": SetupAttempt.self
        case "setup_intent": SetupIntent.self
        case "shipping_rate": ShippingRate.self
        case "source": Source.self
        case "source_mandate_notification": SourceMandateNotification.self
        case "source_transaction": SourceTransaction.self
        case "subscription": Subscription.self
        case "subscription_item": SubscriptionItem.self
        case "subscription_schedule": SubscriptionSchedule.self
        case "tax.association": TaxAssociation.self
        case "tax.calculation": TaxCalculation.self
        case "tax.calculation_line_item": TaxCalculationLineItem.self
        case "tax.location": TaxLocation.self
        case "tax.registration": TaxRegistration.self
        case "tax.settings": TaxSettings.self
        case "tax.transaction": TaxTransaction.self
        case "tax.transaction_line_item": TaxTransactionLineItem.self
        case "tax_code": TaxCode.self
        case "tax_deducted_at_source": TaxDeductedAtSource.self
        case "tax_id": TaxId.self
        case "tax_rate": TaxRate.self
        case "terminal.configuration": TerminalConfiguration.self
        case "terminal.connection_token": TerminalConnectionToken.self
        case "terminal.location": TerminalLocation.self
        case "terminal.onboarding_link": TerminalOnboardingLink.self
        case "terminal.reader": TerminalReader.self
        case "test_helpers.test_clock": TestHelpersTestClock.self
        case "three_d_secure.authentication": ThreeDSecureAuthentication.self
        case "token": Token.self
        case "topup": Topup.self
        case "transfer": Transfer.self
        case "transfer_reversal": TransferReversal.self
        case "treasury.credit_reversal": TreasuryCreditReversal.self
        case "treasury.debit_reversal": TreasuryDebitReversal.self
        case "treasury.financial_account": TreasuryFinancialAccount.self
        case "treasury.financial_account_features": TreasuryFinancialAccountFeatures.self
        case "treasury.inbound_transfer": TreasuryInboundTransfer.self
        case "treasury.outbound_payment": TreasuryOutboundPayment.self
        case "treasury.outbound_transfer": TreasuryOutboundTransfer.self
        case "treasury.received_credit": TreasuryReceivedCredit.self
        case "treasury.received_debit": TreasuryReceivedDebit.self
        case "treasury.transaction": TreasuryTransaction.self
        case "treasury.transaction_entry": TreasuryTransactionEntry.self
        case "webhook_endpoint": WebhookEndpoint.self
        default: nil
        }
    }
}
