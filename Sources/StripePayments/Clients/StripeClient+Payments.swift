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

@_exported import StripeCore
import StripePaymentMethods

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension StripeClient {
    public var balance: BalanceClient { BalanceClient(api: api) }
    public var balanceSettings: BalanceSettingsClient { BalanceSettingsClient(api: api) }
    public var balanceTransactions: BalanceTransactionsClient { BalanceTransactionsClient(api: api) }
    public var charges: ChargesClient { ChargesClient(api: api) }
    public var confirmationTokens: ConfirmationTokensClient { ConfirmationTokensClient(api: api) }
    public var disputes: DisputesClient { DisputesClient(api: api) }
    public var exchangeRates: ExchangeRatesClient { ExchangeRatesClient(api: api) }
    public var paymentAttemptRecords: PaymentAttemptRecordsClient { PaymentAttemptRecordsClient(api: api) }
    public var paymentIntents: PaymentIntentsClient { PaymentIntentsClient(api: api) }
    public var paymentRecords: PaymentRecordsClient { PaymentRecordsClient(api: api) }
    public var payouts: PayoutsClient { PayoutsClient(api: api) }
    public var refunds: RefundsClient { RefundsClient(api: api) }
    public var setupAttempts: SetupAttemptsClient { SetupAttemptsClient(api: api) }
    public var setupIntents: SetupIntentsClient { SetupIntentsClient(api: api) }
    public var threeDSecureAuthentications: ThreeDSecureAuthenticationsClient { ThreeDSecureAuthenticationsClient(api: api) }
}
