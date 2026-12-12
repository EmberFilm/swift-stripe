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

import StripeCheckout
import StripeCore
import StripeProducts
import StripeTax

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe {
    public enum Billing {}
}

extension Stripe.Billing {
    public enum Credit {}
    public enum Customer {}
    public enum TestClocks {}
}

extension Stripe.Billing.Credit {
    public enum Balance {}
}

extension Stripe.Billing.Customer {
    public enum Balance {}
    public enum Portal {}
}
