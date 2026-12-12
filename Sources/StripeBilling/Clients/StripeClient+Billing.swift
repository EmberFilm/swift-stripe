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

import StripeCheckout
@_exported import StripeCore
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension StripeClient {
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
    public var creditNoteLineItems: CreditNoteLineItemsClient { CreditNoteLineItemsClient(api: api) }
    public var creditNotes: CreditNotesClient { CreditNotesClient(api: api) }
    public var customerBalanceTransactions: CustomerBalanceTransactionsClient { CustomerBalanceTransactionsClient(api: api) }
    public var invoicePayments: InvoicePaymentsClient { InvoicePaymentsClient(api: api) }
    public var invoiceRenderingTemplates: InvoiceRenderingTemplatesClient { InvoiceRenderingTemplatesClient(api: api) }
    public var invoiceitems: InvoiceitemsClient { InvoiceitemsClient(api: api) }
    public var invoices: InvoicesClient { InvoicesClient(api: api) }
    public var lineItems: LineItemsClient { LineItemsClient(api: api) }
    public var plans: PlansClient { PlansClient(api: api) }
    public var quotes: QuotesClient { QuotesClient(api: api) }
    public var subscriptionItems: SubscriptionItemsClient { SubscriptionItemsClient(api: api) }
    public var subscriptionSchedules: SubscriptionSchedulesClient { SubscriptionSchedulesClient(api: api) }
    public var subscriptions: SubscriptionsClient { SubscriptionsClient(api: api) }
    public var testHelpersTestClocks: TestHelpersTestClocksClient { TestHelpersTestClocksClient(api: api) }
}
