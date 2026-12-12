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

import StripeBalance
import StripeBilling
import StripeCharges
import StripeCheckout
import StripeClimate
import StripeConnect
import StripeCore
import StripeCustomers
import StripeDisputes
import StripeEntitlements
import StripeEvents
import StripeFileLinks
import StripeFiles
import StripeFinancialConnections
import StripeForwarding
import StripeFraud
import StripeIdentity
import StripeIssuing
import StripeMandates
import StripeMisc
import StripePaymentIntents
import StripePaymentMethodConfigurations
import StripePaymentMethods
import StripePayouts
import StripeProducts
import StripePromotion
import StripeRefunds
import StripeReporting
import StripeSetup
import StripeTax
import StripeTerminal
import StripeThreeDSecure
import StripeTokens
import StripeTreasury
import StripeWebElements

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension StripeClient {
    public var accountLinks: AccountLinksClient { AccountLinksClient(api: api) }
    public var accountSessions: AccountSessionsClient { AccountSessionsClient(api: api) }
    public var accounts: AccountsClient { AccountsClient(api: api) }
    public var applePayDomains: ApplePayDomainsClient { ApplePayDomainsClient(api: api) }
    public var applicationFees: ApplicationFeesClient { ApplicationFeesClient(api: api) }
    public var appsInstalls: AppsInstallsClient { AppsInstallsClient(api: api) }
    public var appsSecrets: AppsSecretsClient { AppsSecretsClient(api: api) }
    public var balance: BalanceClient { BalanceClient(api: api) }
    public var balanceSettings: BalanceSettingsClient { BalanceSettingsClient(api: api) }
    public var balanceTransactions: BalanceTransactionsClient { BalanceTransactionsClient(api: api) }
    public var bankAccounts: BankAccountsClient { BankAccountsClient(api: api) }
    public var billingAlerts: BillingAlertsClient { BillingAlertsClient(api: api) }
    public var billingCreditBalanceSummary: BillingCreditBalanceSummaryClient { BillingCreditBalanceSummaryClient(api: api) }
    public var billingCreditBalanceTransactions: BillingCreditBalanceTransactionsClient { BillingCreditBalanceTransactionsClient(api: api) }
    public var billingCreditGrants: BillingCreditGrantsClient { BillingCreditGrantsClient(api: api) }
    public var billingFeedbackOptions: BillingFeedbackOptionsClient { BillingFeedbackOptionsClient(api: api) }
    public var billingMeterEventAdjustments: BillingMeterEventAdjustmentsClient { BillingMeterEventAdjustmentsClient(api: api) }
    public var billingMeterEventSummaries: BillingMeterEventSummariesClient { BillingMeterEventSummariesClient(api: api) }
    public var billingMeterEvents: BillingMeterEventsClient { BillingMeterEventsClient(api: api) }
    public var billingMeters: BillingMetersClient { BillingMetersClient(api: api) }
    public var billingPortalConfigurations: BillingPortalConfigurationsClient { BillingPortalConfigurationsClient(api: api) }
    public var billingPortalSessions: BillingPortalSessionsClient { BillingPortalSessionsClient(api: api) }
    public var capabilities: CapabilitiesClient { CapabilitiesClient(api: api) }
    public var cards: CardsClient { CardsClient(api: api) }
    public var cashBalances: CashBalancesClient { CashBalancesClient(api: api) }
    public var charges: ChargesClient { ChargesClient(api: api) }
    public var checkoutSessions: CheckoutSessionsClient { CheckoutSessionsClient(api: api) }
    public var climateOrders: ClimateOrdersClient { ClimateOrdersClient(api: api) }
    public var climateProducts: ClimateProductsClient { ClimateProductsClient(api: api) }
    public var climateSuppliers: ClimateSuppliersClient { ClimateSuppliersClient(api: api) }
    public var confirmationTokens: ConfirmationTokensClient { ConfirmationTokensClient(api: api) }
    public var countrySpecs: CountrySpecsClient { CountrySpecsClient(api: api) }
    public var coupons: CouponsClient { CouponsClient(api: api) }
    public var creditNoteLineItems: CreditNoteLineItemsClient { CreditNoteLineItemsClient(api: api) }
    public var creditNotes: CreditNotesClient { CreditNotesClient(api: api) }
    public var customerBalanceTransactions: CustomerBalanceTransactionsClient { CustomerBalanceTransactionsClient(api: api) }
    public var customerCashBalanceTransactions: CustomerCashBalanceTransactionsClient { CustomerCashBalanceTransactionsClient(api: api) }
    public var customerSessions: CustomerSessionsClient { CustomerSessionsClient(api: api) }
    public var customers: CustomersClient { CustomersClient(api: api) }
    public var disputes: DisputesClient { DisputesClient(api: api) }
    public var entitlementsActiveEntitlements: EntitlementsActiveEntitlementsClient { EntitlementsActiveEntitlementsClient(api: api) }
    public var entitlementsFeatures: EntitlementsFeaturesClient { EntitlementsFeaturesClient(api: api) }
    public var ephemeralKeys: EphemeralKeysClient { EphemeralKeysClient(api: api) }
    public var events: EventsClient { EventsClient(api: api) }
    public var exchangeRates: ExchangeRatesClient { ExchangeRatesClient(api: api) }
    public var externalAccounts: ExternalAccountsClient { ExternalAccountsClient(api: api) }
    public var feeRefunds: FeeRefundsClient { FeeRefundsClient(api: api) }
    public var fileLinks: FileLinksClient { FileLinksClient(api: api) }
    public var files: FilesClient { FilesClient(api: api) }
    public var financialConnectionsAccounts: FinancialConnectionsAccountsClient { FinancialConnectionsAccountsClient(api: api) }
    public var financialConnectionsSessions: FinancialConnectionsSessionsClient { FinancialConnectionsSessionsClient(api: api) }
    public var financialConnectionsTransactions: FinancialConnectionsTransactionsClient { FinancialConnectionsTransactionsClient(api: api) }
    public var forwardingRequests: ForwardingRequestsClient { ForwardingRequestsClient(api: api) }
    public var identityVerificationReports: IdentityVerificationReportsClient { IdentityVerificationReportsClient(api: api) }
    public var identityVerificationSessions: IdentityVerificationSessionsClient { IdentityVerificationSessionsClient(api: api) }
    public var invoicePayments: InvoicePaymentsClient { InvoicePaymentsClient(api: api) }
    public var invoiceRenderingTemplates: InvoiceRenderingTemplatesClient { InvoiceRenderingTemplatesClient(api: api) }
    public var invoiceitems: InvoiceitemsClient { InvoiceitemsClient(api: api) }
    public var invoices: InvoicesClient { InvoicesClient(api: api) }
    public var issuingAuthorizations: IssuingAuthorizationsClient { IssuingAuthorizationsClient(api: api) }
    public var issuingCardholders: IssuingCardholdersClient { IssuingCardholdersClient(api: api) }
    public var issuingCards: IssuingCardsClient { IssuingCardsClient(api: api) }
    public var issuingDisputes: IssuingDisputesClient { IssuingDisputesClient(api: api) }
    public var issuingPersonalizationDesigns: IssuingPersonalizationDesignsClient { IssuingPersonalizationDesignsClient(api: api) }
    public var issuingPhysicalBundles: IssuingPhysicalBundlesClient { IssuingPhysicalBundlesClient(api: api) }
    public var issuingTokens: IssuingTokensClient { IssuingTokensClient(api: api) }
    public var issuingTransactions: IssuingTransactionsClient { IssuingTransactionsClient(api: api) }
    public var lineItems: LineItemsClient { LineItemsClient(api: api) }
    public var loginLinks: LoginLinksClient { LoginLinksClient(api: api) }
    public var mandates: MandatesClient { MandatesClient(api: api) }
    public var paymentAttemptRecords: PaymentAttemptRecordsClient { PaymentAttemptRecordsClient(api: api) }
    public var paymentIntents: PaymentIntentsClient { PaymentIntentsClient(api: api) }
    public var paymentLinks: PaymentLinksClient { PaymentLinksClient(api: api) }
    public var paymentMethodConfigurations: PaymentMethodConfigurationsClient { PaymentMethodConfigurationsClient(api: api) }
    public var paymentMethodDomains: PaymentMethodDomainsClient { PaymentMethodDomainsClient(api: api) }
    public var paymentMethods: PaymentMethodsClient { PaymentMethodsClient(api: api) }
    public var paymentRecords: PaymentRecordsClient { PaymentRecordsClient(api: api) }
    public var paymentSources: PaymentSourcesClient { PaymentSourcesClient(api: api) }
    public var payouts: PayoutsClient { PayoutsClient(api: api) }
    public var persons: PersonsClient { PersonsClient(api: api) }
    public var plans: PlansClient { PlansClient(api: api) }
    public var prices: PricesClient { PricesClient(api: api) }
    public var productCatalogTrialOffers: ProductCatalogTrialOffersClient { ProductCatalogTrialOffersClient(api: api) }
    public var productFeatures: ProductFeaturesClient { ProductFeaturesClient(api: api) }
    public var products: ProductsClient { ProductsClient(api: api) }
    public var promotionCodes: PromotionCodesClient { PromotionCodesClient(api: api) }
    public var quotes: QuotesClient { QuotesClient(api: api) }
    public var radarEarlyFraudWarnings: RadarEarlyFraudWarningsClient { RadarEarlyFraudWarningsClient(api: api) }
    public var radarPaymentEvaluations: RadarPaymentEvaluationsClient { RadarPaymentEvaluationsClient(api: api) }
    public var radarValueListItems: RadarValueListItemsClient { RadarValueListItemsClient(api: api) }
    public var radarValueLists: RadarValueListsClient { RadarValueListsClient(api: api) }
    public var refunds: RefundsClient { RefundsClient(api: api) }
    public var reportingReportRuns: ReportingReportRunsClient { ReportingReportRunsClient(api: api) }
    public var reportingReportTypes: ReportingReportTypesClient { ReportingReportTypesClient(api: api) }
    public var reviews: ReviewsClient { ReviewsClient(api: api) }
    public var scheduledQueryRuns: ScheduledQueryRunsClient { ScheduledQueryRunsClient(api: api) }
    public var setupAttempts: SetupAttemptsClient { SetupAttemptsClient(api: api) }
    public var setupIntents: SetupIntentsClient { SetupIntentsClient(api: api) }
    public var shippingRates: ShippingRatesClient { ShippingRatesClient(api: api) }
    public var sources: SourcesClient { SourcesClient(api: api) }
    public var subscriptionItems: SubscriptionItemsClient { SubscriptionItemsClient(api: api) }
    public var subscriptionSchedules: SubscriptionSchedulesClient { SubscriptionSchedulesClient(api: api) }
    public var subscriptions: SubscriptionsClient { SubscriptionsClient(api: api) }
    public var taxAssociation: TaxAssociationClient { TaxAssociationClient(api: api) }
    public var taxCalculations: TaxCalculationsClient { TaxCalculationsClient(api: api) }
    public var taxCodes: TaxCodesClient { TaxCodesClient(api: api) }
    public var taxIds: TaxIdsClient { TaxIdsClient(api: api) }
    public var taxLocations: TaxLocationsClient { TaxLocationsClient(api: api) }
    public var taxRates: TaxRatesClient { TaxRatesClient(api: api) }
    public var taxRegistrations: TaxRegistrationsClient { TaxRegistrationsClient(api: api) }
    public var taxSettings: TaxSettingsClient { TaxSettingsClient(api: api) }
    public var taxTransactions: TaxTransactionsClient { TaxTransactionsClient(api: api) }
    public var terminalConfigurations: TerminalConfigurationsClient { TerminalConfigurationsClient(api: api) }
    public var terminalConnectionTokens: TerminalConnectionTokensClient { TerminalConnectionTokensClient(api: api) }
    public var terminalLocations: TerminalLocationsClient { TerminalLocationsClient(api: api) }
    public var terminalOnboardingLinks: TerminalOnboardingLinksClient { TerminalOnboardingLinksClient(api: api) }
    public var terminalReaders: TerminalReadersClient { TerminalReadersClient(api: api) }
    public var testHelpersTestClocks: TestHelpersTestClocksClient { TestHelpersTestClocksClient(api: api) }
    public var threeDSecureAuthentications: ThreeDSecureAuthenticationsClient { ThreeDSecureAuthenticationsClient(api: api) }
    public var tokens: TokensClient { TokensClient(api: api) }
    public var topups: TopupsClient { TopupsClient(api: api) }
    public var transferReversals: TransferReversalsClient { TransferReversalsClient(api: api) }
    public var transfers: TransfersClient { TransfersClient(api: api) }
    public var treasuryCreditReversals: TreasuryCreditReversalsClient { TreasuryCreditReversalsClient(api: api) }
    public var treasuryDebitReversals: TreasuryDebitReversalsClient { TreasuryDebitReversalsClient(api: api) }
    public var treasuryFinancialAccounts: TreasuryFinancialAccountsClient { TreasuryFinancialAccountsClient(api: api) }
    public var treasuryInboundTransfers: TreasuryInboundTransfersClient { TreasuryInboundTransfersClient(api: api) }
    public var treasuryOutboundPayments: TreasuryOutboundPaymentsClient { TreasuryOutboundPaymentsClient(api: api) }
    public var treasuryOutboundTransfers: TreasuryOutboundTransfersClient { TreasuryOutboundTransfersClient(api: api) }
    public var treasuryReceivedCredits: TreasuryReceivedCreditsClient { TreasuryReceivedCreditsClient(api: api) }
    public var treasuryReceivedDebits: TreasuryReceivedDebitsClient { TreasuryReceivedDebitsClient(api: api) }
    public var treasuryTransactionEntries: TreasuryTransactionEntriesClient { TreasuryTransactionEntriesClient(api: api) }
    public var treasuryTransactions: TreasuryTransactionsClient { TreasuryTransactionsClient(api: api) }
    public var webhookEndpoints: WebhookEndpointsClient { WebhookEndpointsClient(api: api) }
}
