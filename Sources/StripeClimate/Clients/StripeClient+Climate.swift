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
    public var climateOrders: ClimateOrdersClient { ClimateOrdersClient(api: api) }
    public var climateProducts: ClimateProductsClient { ClimateProductsClient(api: api) }
    public var climateSuppliers: ClimateSuppliersClient { ClimateSuppliersClient(api: api) }
}
