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

extension Stripe.Disputes {
    /// A dispute occurs when a customer questions your charge with their card issuer.
    public struct Dispute: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// String representing the object's type.
        public let object: String
        /// Disputed amount.
        public var amount: Int?
        /// List of balance transactions that show funds withdrawn and reinstated to your Stripe account as a result of this.
        public var balanceTransactions: [Stripe.Balance.Transaction]?
        /// ID of the charge that's disputed.
        @Expandable<Stripe.Ref.Charge> public var charge: String?
        /// Time at which the object was created.
        public var created: Date?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// List of eligibility types that are included in `enhanced_evidence`.
        public var enhancedEligibilityTypes: [EnhancedEligibilityTypes]?
        public var evidence: Evidence?
        public var evidenceDetails: EvidenceDetails?
        /// Intended submission method for the dispute.
        public var intendedSubmissionMethod: IntendedSubmissionMethod?
        /// If true, it's still possible to refund the disputed payment.
        public var isChargeRefundable: Bool?
        /// If the object exists in live mode, the value is `true`.
        public var livemode: Bool?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Network-dependent reason code for the dispute.
        public var networkReasonCode: String?
        /// ID of the PaymentIntent that's disputed.
        @Expandable<Stripe.Ref.PaymentIntent> public var paymentIntent: String?
        public var paymentMethodDetails: PaymentMethodDetails?
        /// Reason given by cardholder for dispute.
        public var reason: String?
        /// The current status of a dispute.
        public var status: Status?

        public init(
            id: ID,
            object: String,
            amount: Int? = nil,
            balanceTransactions: [Stripe.Balance.Transaction]? = nil,
            charge: String? = nil,
            created: Date? = nil,
            currency: Stripe.Currency? = nil,
            enhancedEligibilityTypes: [EnhancedEligibilityTypes]? = nil,
            evidence: Evidence? = nil,
            evidenceDetails: EvidenceDetails? = nil,
            intendedSubmissionMethod: IntendedSubmissionMethod? = nil,
            isChargeRefundable: Bool? = nil,
            livemode: Bool? = nil,
            metadata: [String: String]? = nil,
            networkReasonCode: String? = nil,
            paymentIntent: String? = nil,
            paymentMethodDetails: PaymentMethodDetails? = nil,
            reason: String? = nil,
            status: Status? = nil
        ) {
            self.id = id
            self.object = object
            self.amount = amount
            self.balanceTransactions = balanceTransactions
            self._charge = Expandable(id: charge)
            self.created = created
            self.currency = currency
            self.enhancedEligibilityTypes = enhancedEligibilityTypes
            self.evidence = evidence
            self.evidenceDetails = evidenceDetails
            self.intendedSubmissionMethod = intendedSubmissionMethod
            self.isChargeRefundable = isChargeRefundable
            self.livemode = livemode
            self.metadata = metadata
            self.networkReasonCode = networkReasonCode
            self._paymentIntent = Expandable(id: paymentIntent)
            self.paymentMethodDetails = paymentMethodDetails
            self.reason = reason
            self.status = status
        }

        public enum EnhancedEligibilityTypes: String, Codable, Hashable, Sendable {
            case mastercardCompliance = "mastercard_compliance"
            case visaCompellingEvidence3 = "visa_compelling_evidence_3"
            case visaCompliance = "visa_compliance"
        }

        /// Intended submission method for the dispute.
        public enum IntendedSubmissionMethod: String, Codable, Hashable, Sendable {
            case manual
            case preferManual = "prefer_manual"
            case preferSmartDisputes = "prefer_smart_disputes"
            case smartDisputes = "smart_disputes"
        }

        /// The current status of a dispute.
        public enum Status: String, Codable, Hashable, Sendable {
            case appealNeedsResponse = "appeal_needs_response"
            case appealUnderReview = "appeal_under_review"
            case lost
            case needsResponse = "needs_response"
            case prevented
            case underReview = "under_review"
            case warningClosed = "warning_closed"
            case warningNeedsResponse = "warning_needs_response"
            case warningUnderReview = "warning_under_review"
            case won
        }

        public struct Evidence: Codable, Hashable, Sendable {
            /// Any server or activity logs showing proof that the customer accessed or downloaded the purchased digital product.
            public var accessActivityLog: String?
            /// Appeal evidence submitted during the appeal stage.
            public var appeal: Appeal?
            /// The billing address provided by the customer.
            public var billingAddress: String?
            /// Your subscription cancellation policy, as shown to the customer.
            @Expandable<Stripe.Ref.File> public var cancellationPolicy: String?
            /// An explanation of how and when the customer was shown your refund policy prior to purchase.
            public var cancellationPolicyDisclosure: String?
            /// A justification for why the customer's subscription was not canceled.
            public var cancellationRebuttal: String?
            /// Any communication with the customer that you feel is relevant to your case.
            @Expandable<Stripe.Ref.File> public var customerCommunication: String?
            /// The email address of the customer.
            public var customerEmailAddress: String?
            /// The name of the customer.
            public var customerName: String?
            /// The IP address that the customer used when making the purchase.
            public var customerPurchaseIp: String?
            /// A relevant document or contract showing the customer's signature.
            @Expandable<Stripe.Ref.File> public var customerSignature: String?
            /// Documentation for the prior charge that can uniquely identify the charge, such as a receipt, shipping label, work.
            @Expandable<Stripe.Ref.File> public var duplicateChargeDocumentation: String?
            /// An explanation of the difference between the disputed charge versus the prior charge that appears to be a duplicate.
            public var duplicateChargeExplanation: String?
            /// The Stripe ID for the prior charge which appears to be a duplicate of the disputed charge.
            public var duplicateChargeId: String?
            public var enhancedEvidence: EnhancedEvidence?
            /// A description of the product or service that was sold.
            public var productDescription: String?
            /// Any receipt or message sent to the customer notifying them of the charge.
            @Expandable<Stripe.Ref.File> public var receipt: String?
            /// Your refund policy, as shown to the customer.
            @Expandable<Stripe.Ref.File> public var refundPolicy: String?
            /// Documentation demonstrating that the customer was shown your refund policy prior to purchase.
            public var refundPolicyDisclosure: String?
            /// A justification for why the customer is not entitled to a refund.
            public var refundRefusalExplanation: String?
            /// The date on which the customer received or began receiving the purchased service, in a clear human-readable format.
            public var serviceDate: String?
            /// Documentation showing proof that a service was provided to the customer.
            @Expandable<Stripe.Ref.File> public var serviceDocumentation: String?
            /// The address to which a physical product was shipped.
            public var shippingAddress: String?
            /// The delivery service that shipped a physical product, such as Fedex, UPS, USPS, etc.
            public var shippingCarrier: String?
            /// The date on which a physical product began its route to the shipping address, in a clear human-readable format.
            public var shippingDate: String?
            /// Documentation showing proof that a product was shipped to the customer at the same address the customer provided to.
            @Expandable<Stripe.Ref.File> public var shippingDocumentation: String?
            /// The tracking number for a physical product, obtained from the delivery service.
            public var shippingTrackingNumber: String?
            /// Any additional evidence or statements.
            @Expandable<Stripe.Ref.File> public var uncategorizedFile: String?
            /// Any additional evidence or statements.
            public var uncategorizedText: String?

            public init(
                accessActivityLog: String? = nil,
                appeal: Appeal? = nil,
                billingAddress: String? = nil,
                cancellationPolicy: String? = nil,
                cancellationPolicyDisclosure: String? = nil,
                cancellationRebuttal: String? = nil,
                customerCommunication: String? = nil,
                customerEmailAddress: String? = nil,
                customerName: String? = nil,
                customerPurchaseIp: String? = nil,
                customerSignature: String? = nil,
                duplicateChargeDocumentation: String? = nil,
                duplicateChargeExplanation: String? = nil,
                duplicateChargeId: String? = nil,
                enhancedEvidence: EnhancedEvidence? = nil,
                productDescription: String? = nil,
                receipt: String? = nil,
                refundPolicy: String? = nil,
                refundPolicyDisclosure: String? = nil,
                refundRefusalExplanation: String? = nil,
                serviceDate: String? = nil,
                serviceDocumentation: String? = nil,
                shippingAddress: String? = nil,
                shippingCarrier: String? = nil,
                shippingDate: String? = nil,
                shippingDocumentation: String? = nil,
                shippingTrackingNumber: String? = nil,
                uncategorizedFile: String? = nil,
                uncategorizedText: String? = nil
            ) {
                self.accessActivityLog = accessActivityLog
                self.appeal = appeal
                self.billingAddress = billingAddress
                self._cancellationPolicy = Expandable(id: cancellationPolicy)
                self.cancellationPolicyDisclosure = cancellationPolicyDisclosure
                self.cancellationRebuttal = cancellationRebuttal
                self._customerCommunication = Expandable(id: customerCommunication)
                self.customerEmailAddress = customerEmailAddress
                self.customerName = customerName
                self.customerPurchaseIp = customerPurchaseIp
                self._customerSignature = Expandable(id: customerSignature)
                self._duplicateChargeDocumentation = Expandable(id: duplicateChargeDocumentation)
                self.duplicateChargeExplanation = duplicateChargeExplanation
                self.duplicateChargeId = duplicateChargeId
                self.enhancedEvidence = enhancedEvidence
                self.productDescription = productDescription
                self._receipt = Expandable(id: receipt)
                self._refundPolicy = Expandable(id: refundPolicy)
                self.refundPolicyDisclosure = refundPolicyDisclosure
                self.refundRefusalExplanation = refundRefusalExplanation
                self.serviceDate = serviceDate
                self._serviceDocumentation = Expandable(id: serviceDocumentation)
                self.shippingAddress = shippingAddress
                self.shippingCarrier = shippingCarrier
                self.shippingDate = shippingDate
                self._shippingDocumentation = Expandable(id: shippingDocumentation)
                self.shippingTrackingNumber = shippingTrackingNumber
                self._uncategorizedFile = Expandable(id: uncategorizedFile)
                self.uncategorizedText = uncategorizedText
            }

            public struct Appeal: Codable, Hashable, Sendable {
                @Boxed public var card: Card?

                public init(
                    card: Card? = nil
                ) {
                    self._card = Boxed(wrappedValue: card)
                }

                public struct Card: Codable, Hashable, Sendable {
                    /// The reason for filing the appeal.
                    public var reasonForFiling: String?
                    /// One or more document IDs returned by a file upload with a `purpose` value of `dispute_evidence` to support the appeal.
                    public var supportingFiles: [String]?

                    public init(
                        reasonForFiling: String? = nil,
                        supportingFiles: [String]? = nil
                    ) {
                        self.reasonForFiling = reasonForFiling
                        self.supportingFiles = supportingFiles
                    }
                }
            }

            public struct EnhancedEvidence: Codable, Hashable, Sendable {
                public var mastercardCompliance: MastercardCompliance?
                public var visaCompellingEvidence3: VisaCompellingEvidence3?
                public var visaCompliance: VisaCompliance?

                public init(
                    mastercardCompliance: MastercardCompliance? = nil,
                    visaCompellingEvidence3: VisaCompellingEvidence3? = nil,
                    visaCompliance: VisaCompliance? = nil
                ) {
                    self.mastercardCompliance = mastercardCompliance
                    self.visaCompellingEvidence3 = visaCompellingEvidence3
                    self.visaCompliance = visaCompliance
                }

                public struct MastercardCompliance: Codable, Hashable, Sendable {
                    /// A field acknowledging the fee incurred when countering a Mastercard compliance dispute.
                    public var feeAcknowledged: Bool?

                    public init(
                        feeAcknowledged: Bool? = nil
                    ) {
                        self.feeAcknowledged = feeAcknowledged
                    }
                }

                public struct VisaCompellingEvidence3: Codable, Hashable, Sendable {
                    /// Disputed transaction details for Visa Compelling Evidence 3.0 evidence submission.
                    public var disputedTransaction: DisputedTransaction?
                    /// List of exactly two prior undisputed transaction objects for Visa Compelling Evidence 3.0 evidence submission.
                    public var priorUndisputedTransactions: [PriorUndisputedTransactions]?

                    public init(
                        disputedTransaction: DisputedTransaction? = nil,
                        priorUndisputedTransactions: [PriorUndisputedTransactions]? = nil
                    ) {
                        self.disputedTransaction = disputedTransaction
                        self.priorUndisputedTransactions = priorUndisputedTransactions
                    }

                    public struct DisputedTransaction: Codable, Hashable, Sendable {
                        /// User Account ID used to log into business platform.
                        public var customerAccountId: String?
                        /// Unique identifier of the cardholder’s device derived from a combination of at least two hardware and software.
                        public var customerDeviceFingerprint: String?
                        /// Unique identifier of the cardholder’s device such as a device serial number (e.g., International Mobile Equipment.
                        public var customerDeviceId: String?
                        /// The email address of the customer.
                        public var customerEmailAddress: String?
                        /// The IP address that the customer used when making the purchase.
                        public var customerPurchaseIp: String?
                        /// Categorization of disputed payment.
                        public var merchandiseOrServices: MerchandiseOrServices?
                        /// A description of the product or service that was sold.
                        public var productDescription: String?
                        /// The address to which a physical product was shipped.
                        public var shippingAddress: ShippingAddress?

                        public init(
                            customerAccountId: String? = nil,
                            customerDeviceFingerprint: String? = nil,
                            customerDeviceId: String? = nil,
                            customerEmailAddress: String? = nil,
                            customerPurchaseIp: String? = nil,
                            merchandiseOrServices: MerchandiseOrServices? = nil,
                            productDescription: String? = nil,
                            shippingAddress: ShippingAddress? = nil
                        ) {
                            self.customerAccountId = customerAccountId
                            self.customerDeviceFingerprint = customerDeviceFingerprint
                            self.customerDeviceId = customerDeviceId
                            self.customerEmailAddress = customerEmailAddress
                            self.customerPurchaseIp = customerPurchaseIp
                            self.merchandiseOrServices = merchandiseOrServices
                            self.productDescription = productDescription
                            self.shippingAddress = shippingAddress
                        }

                        /// Categorization of disputed payment.
                        public enum MerchandiseOrServices: String, Codable, Hashable, Sendable {
                            case merchandise
                            case services
                        }

                        public struct ShippingAddress: Codable, Hashable, Sendable {
                            /// City, district, suburb, town, or village.
                            public var city: String?
                            /// Two-letter country code (ISO 3166-1 alpha-2).
                            public var country: String?
                            /// Address line 1, such as the street, PO Box, or company name.
                            public var line1: String?
                            /// Address line 2, such as the apartment, suite, unit, or building.
                            public var line2: String?
                            /// ZIP or postal code.
                            public var postalCode: String?
                            /// State, county, province, or region (ISO 3166-2).
                            public var state: String?

                            public init(
                                city: String? = nil,
                                country: String? = nil,
                                line1: String? = nil,
                                line2: String? = nil,
                                postalCode: String? = nil,
                                state: String? = nil
                            ) {
                                self.city = city
                                self.country = country
                                self.line1 = line1
                                self.line2 = line2
                                self.postalCode = postalCode
                                self.state = state
                            }
                        }
                    }

                    public struct PriorUndisputedTransactions: Codable, Hashable, Sendable {
                        /// Stripe charge ID for the Visa Compelling Evidence 3.0 eligible prior charge.
                        public var charge: String?
                        /// User Account ID used to log into business platform.
                        public var customerAccountId: String?
                        /// Unique identifier of the cardholder’s device derived from a combination of at least two hardware and software.
                        public var customerDeviceFingerprint: String?
                        /// Unique identifier of the cardholder’s device such as a device serial number (e.g., International Mobile Equipment.
                        public var customerDeviceId: String?
                        /// The email address of the customer.
                        public var customerEmailAddress: String?
                        /// The IP address that the customer used when making the purchase.
                        public var customerPurchaseIp: String?
                        /// A description of the product or service that was sold.
                        public var productDescription: String?
                        /// The address to which a physical product was shipped.
                        public var shippingAddress: ShippingAddress?

                        public init(
                            charge: String? = nil,
                            customerAccountId: String? = nil,
                            customerDeviceFingerprint: String? = nil,
                            customerDeviceId: String? = nil,
                            customerEmailAddress: String? = nil,
                            customerPurchaseIp: String? = nil,
                            productDescription: String? = nil,
                            shippingAddress: ShippingAddress? = nil
                        ) {
                            self.charge = charge
                            self.customerAccountId = customerAccountId
                            self.customerDeviceFingerprint = customerDeviceFingerprint
                            self.customerDeviceId = customerDeviceId
                            self.customerEmailAddress = customerEmailAddress
                            self.customerPurchaseIp = customerPurchaseIp
                            self.productDescription = productDescription
                            self.shippingAddress = shippingAddress
                        }

                        public struct ShippingAddress: Codable, Hashable, Sendable {
                            /// City, district, suburb, town, or village.
                            public var city: String?
                            /// Two-letter country code (ISO 3166-1 alpha-2).
                            public var country: String?
                            /// Address line 1, such as the street, PO Box, or company name.
                            public var line1: String?
                            /// Address line 2, such as the apartment, suite, unit, or building.
                            public var line2: String?
                            /// ZIP or postal code.
                            public var postalCode: String?
                            /// State, county, province, or region (ISO 3166-2).
                            public var state: String?

                            public init(
                                city: String? = nil,
                                country: String? = nil,
                                line1: String? = nil,
                                line2: String? = nil,
                                postalCode: String? = nil,
                                state: String? = nil
                            ) {
                                self.city = city
                                self.country = country
                                self.line1 = line1
                                self.line2 = line2
                                self.postalCode = postalCode
                                self.state = state
                            }
                        }
                    }
                }

                public struct VisaCompliance: Codable, Hashable, Sendable {
                    /// A field acknowledging the fee incurred when countering a Visa compliance dispute.
                    public var feeAcknowledged: Bool?

                    public init(
                        feeAcknowledged: Bool? = nil
                    ) {
                        self.feeAcknowledged = feeAcknowledged
                    }
                }
            }
        }

        public struct EvidenceDetails: Codable, Hashable, Sendable {
            /// Date by which evidence must be submitted in order to successfully challenge dispute.
            public var dueBy: Date?
            public var enhancedEligibility: EnhancedEligibility?
            /// Whether evidence has been staged for this dispute.
            public var hasEvidence: Bool?
            /// Whether the last evidence submission was submitted past the due date.
            public var pastDue: Bool?
            /// The number of times evidence has been submitted.
            public var submissionCount: Int?
            /// Whether the dispute was submitted manually, with Smart Disputes, or not submitted.
            public var submissionMethod: SubmissionMethod?

            public init(
                dueBy: Date? = nil,
                enhancedEligibility: EnhancedEligibility? = nil,
                hasEvidence: Bool? = nil,
                pastDue: Bool? = nil,
                submissionCount: Int? = nil,
                submissionMethod: SubmissionMethod? = nil
            ) {
                self.dueBy = dueBy
                self.enhancedEligibility = enhancedEligibility
                self.hasEvidence = hasEvidence
                self.pastDue = pastDue
                self.submissionCount = submissionCount
                self.submissionMethod = submissionMethod
            }

            /// Whether the dispute was submitted manually, with Smart Disputes, or not submitted.
            public enum SubmissionMethod: String, Codable, Hashable, Sendable {
                case manual
                case notSubmitted = "not_submitted"
                case smartDisputes = "smart_disputes"
            }

            public struct EnhancedEligibility: Codable, Hashable, Sendable {
                public var mastercardCompliance: MastercardCompliance?
                public var visaCompellingEvidence3: VisaCompellingEvidence3?
                public var visaCompliance: VisaCompliance?

                public init(
                    mastercardCompliance: MastercardCompliance? = nil,
                    visaCompellingEvidence3: VisaCompellingEvidence3? = nil,
                    visaCompliance: VisaCompliance? = nil
                ) {
                    self.mastercardCompliance = mastercardCompliance
                    self.visaCompellingEvidence3 = visaCompellingEvidence3
                    self.visaCompliance = visaCompliance
                }

                public struct MastercardCompliance: Codable, Hashable, Sendable {
                    /// Mastercard compliance eligibility status.
                    public var status: Status?

                    public init(
                        status: Status? = nil
                    ) {
                        self.status = status
                    }

                    /// Mastercard compliance eligibility status.
                    public enum Status: String, Codable, Hashable, Sendable {
                        case feeAcknowledged = "fee_acknowledged"
                        case requiresFeeAcknowledgement = "requires_fee_acknowledgement"
                    }
                }

                public struct VisaCompellingEvidence3: Codable, Hashable, Sendable {
                    /// List of actions required to qualify dispute for Visa Compelling Evidence 3.0 evidence submission.
                    public var requiredActions: [RequiredActions]?
                    /// Visa Compelling Evidence 3.0 eligibility status.
                    public var status: Status?

                    public init(
                        requiredActions: [RequiredActions]? = nil,
                        status: Status? = nil
                    ) {
                        self.requiredActions = requiredActions
                        self.status = status
                    }

                    public enum RequiredActions: String, Codable, Hashable, Sendable {
                        case missingCustomerIdentifiers = "missing_customer_identifiers"
                        case missingDisputedTransactionDescription = "missing_disputed_transaction_description"
                        case missingMerchandiseOrServices = "missing_merchandise_or_services"
                        case missingPriorUndisputedTransactionDescription = "missing_prior_undisputed_transaction_description"
                        case missingPriorUndisputedTransactions = "missing_prior_undisputed_transactions"
                    }

                    /// Visa Compelling Evidence 3.0 eligibility status.
                    public enum Status: String, Codable, Hashable, Sendable {
                        case notQualified = "not_qualified"
                        case qualified
                        case requiresAction = "requires_action"
                    }
                }

                public struct VisaCompliance: Codable, Hashable, Sendable {
                    /// Visa compliance eligibility status.
                    public var status: Status?

                    public init(
                        status: Status? = nil
                    ) {
                        self.status = status
                    }

                    /// Visa compliance eligibility status.
                    public enum Status: String, Codable, Hashable, Sendable {
                        case feeAcknowledged = "fee_acknowledged"
                        case requiresFeeAcknowledgement = "requires_fee_acknowledgement"
                    }
                }
            }
        }

        public struct PaymentMethodDetails: Codable, Hashable, Sendable {
            /// Payment method type.
            public var `type`: Type?
            /// The payload `type` selects.
            public var details: Details

            fileprivate enum CodingKeys: String, CodingKey {
                case `type`
                case amazonPay
                case card
                case klarna
                case paypal
            }

            public init(
                `type`: Type? = nil,
                details: Details
            ) {
                self.`type` = `type`
                self.details = details
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                self.`type` = try container.decodeIfPresent(Type.self, forKey: .`type`)
                self.details = try Details(type: try container.decodeIfPresent(String.self, forKey: .type) ?? "", from: container)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encodeIfPresent(`type`, forKey: .`type`)
                try details.encode(into: &container)
            }

            /// Payment method type.
            public enum `Type`: String, Codable, Hashable, Sendable {
                case amazonPay = "amazon_pay"
                case card
                case klarna
                case paypal
            }

            public struct AmazonPay: Codable, Hashable, Sendable {
                /// The AmazonPay dispute type, chargeback or claim.
                public var disputeType: DisputeType?

                public init(
                    disputeType: DisputeType? = nil
                ) {
                    self.disputeType = disputeType
                }

                /// The AmazonPay dispute type, chargeback or claim.
                public enum DisputeType: String, Codable, Hashable, Sendable {
                    case chargeback
                    case claim
                }
            }

            public struct Card: Codable, Hashable, Sendable {
                /// Card brand.
                public var brand: String?
                /// The type of dispute opened.
                public var caseType: CaseType?
                /// Identifies which network this charge was processed on.
                public var network: String?
                /// The card network's specific dispute reason code, which maps to one of Stripe's primary dispute categories to simplify.
                public var networkReasonCode: String?

                public init(
                    brand: String? = nil,
                    caseType: CaseType? = nil,
                    network: String? = nil,
                    networkReasonCode: String? = nil
                ) {
                    self.brand = brand
                    self.caseType = caseType
                    self.network = network
                    self.networkReasonCode = networkReasonCode
                }

                /// The type of dispute opened.
                public enum CaseType: String, Codable, Hashable, Sendable {
                    case block
                    case chargeback
                    case compliance
                    case inquiry
                    case resolution
                }
            }

            public struct Klarna: Codable, Hashable, Sendable {
                /// Chargeback loss reason mapped by Stripe from Klarna's chargeback loss reason.
                public var chargebackLossReasonCode: String?
                /// The reason for the dispute as defined by Klarna.
                public var reasonCode: String?

                public init(
                    chargebackLossReasonCode: String? = nil,
                    reasonCode: String? = nil
                ) {
                    self.chargebackLossReasonCode = chargebackLossReasonCode
                    self.reasonCode = reasonCode
                }
            }

            public struct Paypal: Codable, Hashable, Sendable {
                /// The ID of the dispute in PayPal.
                public var caseId: String?
                /// The reason for the dispute as defined by PayPal.
                public var reasonCode: String?

                public init(
                    caseId: String? = nil,
                    reasonCode: String? = nil
                ) {
                    self.caseId = caseId
                    self.reasonCode = reasonCode
                }
            }

            /// The payload `type` selects; `unknown` carries a type this package does not model.
            public indirect enum Details: Hashable, Sendable {
                case amazonPay(AmazonPay)
                case card(Card)
                case klarna(Klarna)
                case paypal(Paypal)
                case unknown(type: String)

                public var amazonPay: AmazonPay? {
                    if case .amazonPay(let value) = self { return value }
                    return nil
                }
                public var card: Card? {
                    if case .card(let value) = self { return value }
                    return nil
                }
                public var klarna: Klarna? {
                    if case .klarna(let value) = self { return value }
                    return nil
                }
                public var paypal: Paypal? {
                    if case .paypal(let value) = self { return value }
                    return nil
                }

                fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                    switch type {
                    case "amazon_pay":
                        if let value = try container.decodeIfPresent(AmazonPay.self, forKey: .amazonPay) {
                            self = .amazonPay(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "card":
                        if let value = try container.decodeIfPresent(Card.self, forKey: .card) {
                            self = .card(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "klarna":
                        if let value = try container.decodeIfPresent(Klarna.self, forKey: .klarna) {
                            self = .klarna(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    case "paypal":
                        if let value = try container.decodeIfPresent(Paypal.self, forKey: .paypal) {
                            self = .paypal(value)
                        } else {
                            self = .unknown(type: type)
                        }
                    default: self = .unknown(type: type)
                    }
                }

                fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                    switch self {
                    case .amazonPay(let value): try container.encode(value, forKey: .amazonPay)
                    case .card(let value): try container.encode(value, forKey: .card)
                    case .klarna(let value): try container.encode(value, forKey: .klarna)
                    case .paypal(let value): try container.encode(value, forKey: .paypal)
                    default: break
                    }
                }
            }
        }
    }
}

extension Stripe.Ref.Dispute: Stripe.ResourceReference {
    public typealias Model = Stripe.Disputes.Dispute
}
