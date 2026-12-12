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

import StripeBilling
import StripeCore

extension StripeClient {
    @available(*, deprecated, renamed: "billingPortalSessions")
    public var portalSessions: BillingPortalSessionsClient { billingPortalSessions }
}
