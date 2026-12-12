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
    public var accountLinks: AccountLinksClient { AccountLinksClient(api: api) }
    public var accountSessions: AccountSessionsClient { AccountSessionsClient(api: api) }
    public var accounts: AccountsClient { AccountsClient(api: api) }
    public var applicationFees: ApplicationFeesClient { ApplicationFeesClient(api: api) }
    public var appsInstalls: AppsInstallsClient { AppsInstallsClient(api: api) }
    public var appsSecrets: AppsSecretsClient { AppsSecretsClient(api: api) }
    public var capabilities: CapabilitiesClient { CapabilitiesClient(api: api) }
    public var countrySpecs: CountrySpecsClient { CountrySpecsClient(api: api) }
    public var feeRefunds: FeeRefundsClient { FeeRefundsClient(api: api) }
    public var loginLinks: LoginLinksClient { LoginLinksClient(api: api) }
    public var persons: PersonsClient { PersonsClient(api: api) }
    public var topups: TopupsClient { TopupsClient(api: api) }
    public var transferReversals: TransferReversalsClient { TransferReversalsClient(api: api) }
    public var transfers: TransfersClient { TransfersClient(api: api) }
}
