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
    public var terminalConfigurations: TerminalConfigurationsClient { TerminalConfigurationsClient(api: api) }
    public var terminalConnectionTokens: TerminalConnectionTokensClient { TerminalConnectionTokensClient(api: api) }
    public var terminalLocations: TerminalLocationsClient { TerminalLocationsClient(api: api) }
    public var terminalOnboardingLinks: TerminalOnboardingLinksClient { TerminalOnboardingLinksClient(api: api) }
    public var terminalReaders: TerminalReadersClient { TerminalReadersClient(api: api) }
}
