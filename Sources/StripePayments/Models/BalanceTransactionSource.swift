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

import StripeCore
import StripePaymentMethods

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe {
    public indirect enum BalanceTransactionSource: Codable, Hashable, Sendable {
        case applicationFee(Stripe.Resource<Stripe.Ref.ApplicationFee>)
        case charge(Stripe.Charges.Charge)
        case connectCollectionTransfer(Stripe.Resource<Stripe.Ref.ConnectCollectionTransfer>)
        case customerCashBalanceTransaction(Stripe.Resource<Stripe.Ref.CustomerCashBalanceTransaction>)
        case dispute(Stripe.Disputes.Dispute)
        case feeRefund(Stripe.Resource<Stripe.Ref.FeeRefund>)
        case issuingAuthorization(Stripe.Resource<Stripe.Ref.IssuingAuthorization>)
        case issuingDispute(Stripe.Resource<Stripe.Ref.IssuingDispute>)
        case issuingTransaction(Stripe.Resource<Stripe.Ref.IssuingTransaction>)
        case payout(Stripe.Payouts.Payout)
        case refund(Stripe.Refunds.Refund)
        case reserveTransaction(Stripe.Reserve.Transaction)
        case taxDeductedAtSource(TaxDeductedAtSource)
        case topup(Stripe.Resource<Stripe.Ref.Topup>)
        case transfer(Stripe.Resource<Stripe.Ref.Transfer>)
        case transferReversal(Stripe.Resource<Stripe.Ref.TransferReversal>)
        case unknown(object: String)

        public var applicationFee: Stripe.Resource<Stripe.Ref.ApplicationFee>? {
            if case .applicationFee(let value) = self { return value }
            return nil
        }
        public var charge: Stripe.Charges.Charge? {
            if case .charge(let value) = self { return value }
            return nil
        }
        public var connectCollectionTransfer: Stripe.Resource<Stripe.Ref.ConnectCollectionTransfer>? {
            if case .connectCollectionTransfer(let value) = self { return value }
            return nil
        }
        public var customerCashBalanceTransaction: Stripe.Resource<Stripe.Ref.CustomerCashBalanceTransaction>? {
            if case .customerCashBalanceTransaction(let value) = self { return value }
            return nil
        }
        public var dispute: Stripe.Disputes.Dispute? {
            if case .dispute(let value) = self { return value }
            return nil
        }
        public var feeRefund: Stripe.Resource<Stripe.Ref.FeeRefund>? {
            if case .feeRefund(let value) = self { return value }
            return nil
        }
        public var issuingAuthorization: Stripe.Resource<Stripe.Ref.IssuingAuthorization>? {
            if case .issuingAuthorization(let value) = self { return value }
            return nil
        }
        public var issuingDispute: Stripe.Resource<Stripe.Ref.IssuingDispute>? {
            if case .issuingDispute(let value) = self { return value }
            return nil
        }
        public var issuingTransaction: Stripe.Resource<Stripe.Ref.IssuingTransaction>? {
            if case .issuingTransaction(let value) = self { return value }
            return nil
        }
        public var payout: Stripe.Payouts.Payout? {
            if case .payout(let value) = self { return value }
            return nil
        }
        public var refund: Stripe.Refunds.Refund? {
            if case .refund(let value) = self { return value }
            return nil
        }
        public var reserveTransaction: Stripe.Reserve.Transaction? {
            if case .reserveTransaction(let value) = self { return value }
            return nil
        }
        public var taxDeductedAtSource: TaxDeductedAtSource? {
            if case .taxDeductedAtSource(let value) = self { return value }
            return nil
        }
        public var topup: Stripe.Resource<Stripe.Ref.Topup>? {
            if case .topup(let value) = self { return value }
            return nil
        }
        public var transfer: Stripe.Resource<Stripe.Ref.Transfer>? {
            if case .transfer(let value) = self { return value }
            return nil
        }
        public var transferReversal: Stripe.Resource<Stripe.Ref.TransferReversal>? {
            if case .transferReversal(let value) = self { return value }
            return nil
        }

        private enum CodingKeys: String, CodingKey {
            case object
        }

        public init(from decoder: any Decoder) throws {
            let object = try decoder.container(keyedBy: CodingKeys.self).decode(String.self, forKey: .object)
            switch object {
            case "application_fee": self = .applicationFee(try Stripe.Resource<Stripe.Ref.ApplicationFee>(from: decoder))
            case "charge": self = .charge(try Stripe.Charges.Charge(from: decoder))
            case "connect_collection_transfer":
                self = .connectCollectionTransfer(try Stripe.Resource<Stripe.Ref.ConnectCollectionTransfer>(from: decoder))
            case "customer_cash_balance_transaction":
                self = .customerCashBalanceTransaction(try Stripe.Resource<Stripe.Ref.CustomerCashBalanceTransaction>(from: decoder))
            case "dispute": self = .dispute(try Stripe.Disputes.Dispute(from: decoder))
            case "fee_refund": self = .feeRefund(try Stripe.Resource<Stripe.Ref.FeeRefund>(from: decoder))
            case "issuing.authorization": self = .issuingAuthorization(try Stripe.Resource<Stripe.Ref.IssuingAuthorization>(from: decoder))
            case "issuing.dispute": self = .issuingDispute(try Stripe.Resource<Stripe.Ref.IssuingDispute>(from: decoder))
            case "issuing.transaction": self = .issuingTransaction(try Stripe.Resource<Stripe.Ref.IssuingTransaction>(from: decoder))
            case "payout": self = .payout(try Stripe.Payouts.Payout(from: decoder))
            case "refund": self = .refund(try Stripe.Refunds.Refund(from: decoder))
            case "reserve_transaction": self = .reserveTransaction(try Stripe.Reserve.Transaction(from: decoder))
            case "tax_deducted_at_source": self = .taxDeductedAtSource(try TaxDeductedAtSource(from: decoder))
            case "topup": self = .topup(try Stripe.Resource<Stripe.Ref.Topup>(from: decoder))
            case "transfer": self = .transfer(try Stripe.Resource<Stripe.Ref.Transfer>(from: decoder))
            case "transfer_reversal": self = .transferReversal(try Stripe.Resource<Stripe.Ref.TransferReversal>(from: decoder))
            default: self = .unknown(object: object)
            }
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .applicationFee(let value): try value.encode(to: encoder)
            case .charge(let value): try value.encode(to: encoder)
            case .connectCollectionTransfer(let value): try value.encode(to: encoder)
            case .customerCashBalanceTransaction(let value): try value.encode(to: encoder)
            case .dispute(let value): try value.encode(to: encoder)
            case .feeRefund(let value): try value.encode(to: encoder)
            case .issuingAuthorization(let value): try value.encode(to: encoder)
            case .issuingDispute(let value): try value.encode(to: encoder)
            case .issuingTransaction(let value): try value.encode(to: encoder)
            case .payout(let value): try value.encode(to: encoder)
            case .refund(let value): try value.encode(to: encoder)
            case .reserveTransaction(let value): try value.encode(to: encoder)
            case .taxDeductedAtSource(let value): try value.encode(to: encoder)
            case .topup(let value): try value.encode(to: encoder)
            case .transfer(let value): try value.encode(to: encoder)
            case .transferReversal(let value): try value.encode(to: encoder)
            case .unknown(let object):
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(object, forKey: .object)
            }
        }
    }
}

extension Stripe.Ref.BalanceTransactionSource: Stripe.ResourceReference {
    public typealias Model = Stripe.BalanceTransactionSource
}
