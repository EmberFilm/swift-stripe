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
import StripeIssuing

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension StripeClient {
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
}
