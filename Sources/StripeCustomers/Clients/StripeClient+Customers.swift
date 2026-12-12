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
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension StripeClient {
    public var cashBalances: CashBalancesClient { CashBalancesClient(api: api) }
    public var customerCashBalanceTransactions: CustomerCashBalanceTransactionsClient { CustomerCashBalanceTransactionsClient(api: api) }
    public var customerSessions: CustomerSessionsClient { CustomerSessionsClient(api: api) }
    public var customers: CustomersClient { CustomersClient(api: api) }
    public var ephemeralKeys: EphemeralKeysClient { EphemeralKeysClient(api: api) }
}
