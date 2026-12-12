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
    public var radarEarlyFraudWarnings: RadarEarlyFraudWarningsClient { RadarEarlyFraudWarningsClient(api: api) }
    public var radarPaymentEvaluations: RadarPaymentEvaluationsClient { RadarPaymentEvaluationsClient(api: api) }
    public var radarValueListItems: RadarValueListItemsClient { RadarValueListItemsClient(api: api) }
    public var radarValueLists: RadarValueListsClient { RadarValueListsClient(api: api) }
    public var reviews: ReviewsClient { ReviewsClient(api: api) }
}
