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
    public var applePayDomains: ApplePayDomainsClient { ApplePayDomainsClient(api: api) }
    public var bankAccounts: BankAccountsClient { BankAccountsClient(api: api) }
    public var cards: CardsClient { CardsClient(api: api) }
    public var externalAccounts: ExternalAccountsClient { ExternalAccountsClient(api: api) }
    public var mandates: MandatesClient { MandatesClient(api: api) }
    public var paymentMethodConfigurations: PaymentMethodConfigurationsClient { PaymentMethodConfigurationsClient(api: api) }
    public var paymentMethodDomains: PaymentMethodDomainsClient { PaymentMethodDomainsClient(api: api) }
    public var paymentMethods: PaymentMethodsClient { PaymentMethodsClient(api: api) }
    public var paymentSources: PaymentSourcesClient { PaymentSourcesClient(api: api) }
    public var sources: SourcesClient { SourcesClient(api: api) }
    public var tokens: TokensClient { TokensClient(api: api) }
}
