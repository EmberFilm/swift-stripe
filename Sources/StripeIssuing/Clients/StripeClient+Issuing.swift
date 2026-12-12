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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension StripeClient {
    public var issuingAuthorizations: IssuingAuthorizationsClient { IssuingAuthorizationsClient(api: api) }
    public var issuingCardholders: IssuingCardholdersClient { IssuingCardholdersClient(api: api) }
    public var issuingCards: IssuingCardsClient { IssuingCardsClient(api: api) }
    public var issuingDisputes: IssuingDisputesClient { IssuingDisputesClient(api: api) }
    public var issuingPersonalizationDesigns: IssuingPersonalizationDesignsClient { IssuingPersonalizationDesignsClient(api: api) }
    public var issuingPhysicalBundles: IssuingPhysicalBundlesClient { IssuingPhysicalBundlesClient(api: api) }
    public var issuingTokens: IssuingTokensClient { IssuingTokensClient(api: api) }
    public var issuingTransactions: IssuingTransactionsClient { IssuingTransactionsClient(api: api) }
}
