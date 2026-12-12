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
    public var taxAssociation: TaxAssociationClient { TaxAssociationClient(api: api) }
    public var taxCalculations: TaxCalculationsClient { TaxCalculationsClient(api: api) }
    public var taxCodes: TaxCodesClient { TaxCodesClient(api: api) }
    public var taxIds: TaxIdsClient { TaxIdsClient(api: api) }
    public var taxLocations: TaxLocationsClient { TaxLocationsClient(api: api) }
    public var taxRates: TaxRatesClient { TaxRatesClient(api: api) }
    public var taxRegistrations: TaxRegistrationsClient { TaxRegistrationsClient(api: api) }
    public var taxSettings: TaxSettingsClient { TaxSettingsClient(api: api) }
    public var taxTransactions: TaxTransactionsClient { TaxTransactionsClient(api: api) }
}
