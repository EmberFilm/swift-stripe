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
import StripeEntitlements

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension StripeClient {
    public var coupons: CouponsClient { CouponsClient(api: api) }
    public var prices: PricesClient { PricesClient(api: api) }
    public var productCatalogTrialOffers: ProductCatalogTrialOffersClient { ProductCatalogTrialOffersClient(api: api) }
    public var productFeatures: ProductFeaturesClient { ProductFeaturesClient(api: api) }
    public var products: ProductsClient { ProductsClient(api: api) }
    public var promotionCodes: PromotionCodesClient { PromotionCodesClient(api: api) }
    public var shippingRates: ShippingRatesClient { ShippingRatesClient(api: api) }
}
