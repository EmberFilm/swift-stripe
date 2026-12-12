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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

extension Stripe {
    /// Objects more than one resource embeds.
    public enum Shared {}
}

// api_errors
extension Stripe.Shared {
    public struct ApiErrors: Codable, Hashable, Sendable {
        /// For card errors resulting from a card issuer decline, a short string indicating how to proceed with an error if they.
        public var adviceCode: String?
        /// For card errors, the ID of the failed charge.
        public var charge: String?
        /// For some errors that could be handled programmatically, a short string indicating the error code reported.
        public var code: Code?
        /// For card errors resulting from a card issuer decline, a short string indicating the card issuer's reason for the.
        public var declineCode: String?
        /// A URL to more information about the error code reported.
        public var docUrl: String?
        /// A human-readable message providing more details about the error.
        public var message: String?
        /// For card errors resulting from a card issuer decline, a 2 digit code which indicates the advice given to merchant by.
        public var networkAdviceCode: String?
        /// For payments declined by the network, an alphanumeric code which indicates the reason the payment failed.
        public var networkDeclineCode: String?
        /// If the error is parameter-specific, the parameter related to the error.
        public var param: String?
        public var paymentIntent: Stripe.Resource<Stripe.Ref.PaymentIntent>?
        public var paymentMethod: Stripe.Resource<Stripe.Ref.PaymentMethod>?
        /// If the error is specific to the type of payment method, the payment method type that had a problem.
        public var paymentMethodType: String?
        /// A URL to the request log entry in your dashboard.
        public var requestLogUrl: String?
        public var setupIntent: Stripe.Resource<Stripe.Ref.SetupIntent>?
        public var source: Stripe.Resource<Stripe.Ref.PaymentSource>?
        /// The type of error returned.
        public var `type`: Type?

        public init(
            adviceCode: String? = nil,
            charge: String? = nil,
            code: Code? = nil,
            declineCode: String? = nil,
            docUrl: String? = nil,
            message: String? = nil,
            networkAdviceCode: String? = nil,
            networkDeclineCode: String? = nil,
            param: String? = nil,
            paymentIntent: Stripe.Resource<Stripe.Ref.PaymentIntent>? = nil,
            paymentMethod: Stripe.Resource<Stripe.Ref.PaymentMethod>? = nil,
            paymentMethodType: String? = nil,
            requestLogUrl: String? = nil,
            setupIntent: Stripe.Resource<Stripe.Ref.SetupIntent>? = nil,
            source: Stripe.Resource<Stripe.Ref.PaymentSource>? = nil,
            `type`: Type? = nil
        ) {
            self.adviceCode = adviceCode
            self.charge = charge
            self.code = code
            self.declineCode = declineCode
            self.docUrl = docUrl
            self.message = message
            self.networkAdviceCode = networkAdviceCode
            self.networkDeclineCode = networkDeclineCode
            self.param = param
            self.paymentIntent = paymentIntent
            self.paymentMethod = paymentMethod
            self.paymentMethodType = paymentMethodType
            self.requestLogUrl = requestLogUrl
            self.setupIntent = setupIntent
            self.source = source
            self.`type` = `type`
        }

        // swift-format-ignore: DontRepeatTypeInStaticProperties
        /// For some errors that could be handled programmatically, a short string indicating the error code reported.
        ///
        /// Stripe adds values over time; one not listed here still decodes, as its ``rawValue``.
        public struct Code: RawRepresentable, Codable, Hashable, Sendable {
            public let rawValue: String

            public init(rawValue: String) { self.rawValue = rawValue }

            public static let accountClosed = Self(rawValue: "account_closed")
            public static let accountCountryInvalidAddress = Self(rawValue: "account_country_invalid_address")
            public static let accountErrorCountryChangeRequiresAdditionalSteps = Self(
                rawValue: "account_error_country_change_requires_additional_steps"
            )
            public static let accountInformationMismatch = Self(rawValue: "account_information_mismatch")
            public static let accountInvalid = Self(rawValue: "account_invalid")
            public static let accountNumberInvalid = Self(rawValue: "account_number_invalid")
            public static let accountTokenRequiredForV2Account = Self(rawValue: "account_token_required_for_v2_account")
            public static let acssDebitSessionIncomplete = Self(rawValue: "acss_debit_session_incomplete")
            public static let actionBlocked = Self(rawValue: "action_blocked")
            public static let alipayUpgradeRequired = Self(rawValue: "alipay_upgrade_required")
            public static let amountTooLarge = Self(rawValue: "amount_too_large")
            public static let amountTooSmall = Self(rawValue: "amount_too_small")
            public static let anomalousMoneyMovementRequest = Self(rawValue: "anomalous_money_movement_request")
            public static let apiKeyExpired = Self(rawValue: "api_key_expired")
            public static let applicationFeesNotAllowed = Self(rawValue: "application_fees_not_allowed")
            public static let approvalRequired = Self(rawValue: "approval_required")
            public static let authenticationFailure = Self(rawValue: "authentication_failure")
            public static let authenticationRequired = Self(rawValue: "authentication_required")
            public static let balanceInsufficient = Self(rawValue: "balance_insufficient")
            public static let balanceInvalidParameter = Self(rawValue: "balance_invalid_parameter")
            public static let bankAccountBadRoutingNumbers = Self(rawValue: "bank_account_bad_routing_numbers")
            public static let bankAccountDeclined = Self(rawValue: "bank_account_declined")
            public static let bankAccountExists = Self(rawValue: "bank_account_exists")
            public static let bankAccountRestricted = Self(rawValue: "bank_account_restricted")
            public static let bankAccountUnusable = Self(rawValue: "bank_account_unusable")
            public static let bankAccountUnverified = Self(rawValue: "bank_account_unverified")
            public static let bankAccountVerificationFailed = Self(rawValue: "bank_account_verification_failed")
            public static let billingInvalidMandate = Self(rawValue: "billing_invalid_mandate")
            public static let bitcoinUpgradeRequired = Self(rawValue: "bitcoin_upgrade_required")
            public static let capabilityNotActive = Self(rawValue: "capability_not_active")
            public static let captureChargeAuthorizationExpired = Self(rawValue: "capture_charge_authorization_expired")
            public static let captureUnauthorizedPayment = Self(rawValue: "capture_unauthorized_payment")
            public static let cardDeclineRateLimitExceeded = Self(rawValue: "card_decline_rate_limit_exceeded")
            public static let cardDeclined = Self(rawValue: "card_declined")
            public static let cardholderPhoneNumberRequired = Self(rawValue: "cardholder_phone_number_required")
            public static let chargeAlreadyCaptured = Self(rawValue: "charge_already_captured")
            public static let chargeAlreadyRefunded = Self(rawValue: "charge_already_refunded")
            public static let chargeDisputed = Self(rawValue: "charge_disputed")
            public static let chargeExceedsSourceLimit = Self(rawValue: "charge_exceeds_source_limit")
            public static let chargeExceedsTransactionLimit = Self(rawValue: "charge_exceeds_transaction_limit")
            public static let chargeExpiredForCapture = Self(rawValue: "charge_expired_for_capture")
            public static let chargeInvalidParameter = Self(rawValue: "charge_invalid_parameter")
            public static let chargeNotRefundable = Self(rawValue: "charge_not_refundable")
            public static let clearingCodeUnsupported = Self(rawValue: "clearing_code_unsupported")
            public static let countryCodeInvalid = Self(rawValue: "country_code_invalid")
            public static let countryUnsupported = Self(rawValue: "country_unsupported")
            public static let couponExpired = Self(rawValue: "coupon_expired")
            public static let customerMaxPaymentMethods = Self(rawValue: "customer_max_payment_methods")
            public static let customerMaxSubscriptions = Self(rawValue: "customer_max_subscriptions")
            public static let customerSessionExpired = Self(rawValue: "customer_session_expired")
            public static let customerTaxLocationInvalid = Self(rawValue: "customer_tax_location_invalid")
            public static let debitNotAuthorized = Self(rawValue: "debit_not_authorized")
            public static let disputeEvidencePageLimitExceeded = Self(rawValue: "dispute_evidence_page_limit_exceeded")
            public static let emailInvalid = Self(rawValue: "email_invalid")
            public static let expiredCard = Self(rawValue: "expired_card")
            public static let expiredPaymentMethod = Self(rawValue: "expired_payment_method")
            public static let failedTaxCalculation = Self(rawValue: "failed_tax_calculation")
            public static let financialAccountBalanceDoesNotSupportCurrency = Self(rawValue: "financial_account_balance_does_not_support_currency")
            public static let financialAccountCapabilityNotEnabled = Self(rawValue: "financial_account_capability_not_enabled")
            public static let financialAccountCapabilityRestricted = Self(rawValue: "financial_account_capability_restricted")
            public static let financialConnectionsAccountInactive = Self(rawValue: "financial_connections_account_inactive")
            public static let financialConnectionsAccountPendingAccountNumbers = Self(
                rawValue: "financial_connections_account_pending_account_numbers"
            )
            public static let financialConnectionsAccountUnavailableAccountNumbers = Self(
                rawValue: "financial_connections_account_unavailable_account_numbers"
            )
            public static let financialConnectionsConsentLocaleInvalid = Self(rawValue: "financial_connections_consent_locale_invalid")
            public static let financialConnectionsConsentLocaleUnsupported = Self(rawValue: "financial_connections_consent_locale_unsupported")
            public static let financialConnectionsNoSuccessfulTransactionRefresh = Self(
                rawValue: "financial_connections_no_successful_transaction_refresh"
            )
            public static let forwardingApiInactive = Self(rawValue: "forwarding_api_inactive")
            public static let forwardingApiInvalidParameter = Self(rawValue: "forwarding_api_invalid_parameter")
            public static let forwardingApiRetryableUpstreamError = Self(rawValue: "forwarding_api_retryable_upstream_error")
            public static let forwardingApiUpstreamConnectionError = Self(rawValue: "forwarding_api_upstream_connection_error")
            public static let forwardingApiUpstreamConnectionTimeout = Self(rawValue: "forwarding_api_upstream_connection_timeout")
            public static let forwardingApiUpstreamError = Self(rawValue: "forwarding_api_upstream_error")
            public static let idempotencyKeyInUse = Self(rawValue: "idempotency_key_in_use")
            public static let inactiveApiOperationConfirmationRequired = Self(rawValue: "inactive_api_operation_confirmation_required")
            public static let incorrectAddress = Self(rawValue: "incorrect_address")
            public static let incorrectCvc = Self(rawValue: "incorrect_cvc")
            public static let incorrectNumber = Self(rawValue: "incorrect_number")
            public static let incorrectPostalCode = Self(rawValue: "incorrect_postal_code")
            public static let incorrectZip = Self(rawValue: "incorrect_zip")
            public static let indiaRecurringPaymentMandateCanceled = Self(rawValue: "india_recurring_payment_mandate_canceled")
            public static let instantPayoutsConfigDisabled = Self(rawValue: "instant_payouts_config_disabled")
            public static let instantPayoutsCurrencyDisabled = Self(rawValue: "instant_payouts_currency_disabled")
            public static let instantPayoutsLimitExceeded = Self(rawValue: "instant_payouts_limit_exceeded")
            public static let instantPayoutsUnsupported = Self(rawValue: "instant_payouts_unsupported")
            public static let insufficientFunds = Self(rawValue: "insufficient_funds")
            public static let intentInvalidState = Self(rawValue: "intent_invalid_state")
            public static let intentVerificationMethodMissing = Self(rawValue: "intent_verification_method_missing")
            public static let invalidCanceledSubscriptionFields = Self(rawValue: "invalid_canceled_subscription_fields")
            public static let invalidCardType = Self(rawValue: "invalid_card_type")
            public static let invalidCharacters = Self(rawValue: "invalid_characters")
            public static let invalidChargeAmount = Self(rawValue: "invalid_charge_amount")
            public static let invalidCvc = Self(rawValue: "invalid_cvc")
            public static let invalidExpiryMonth = Self(rawValue: "invalid_expiry_month")
            public static let invalidExpiryYear = Self(rawValue: "invalid_expiry_year")
            public static let invalidMandateReferencePrefixFormat = Self(rawValue: "invalid_mandate_reference_prefix_format")
            public static let invalidNumber = Self(rawValue: "invalid_number")
            public static let invalidSourceUsage = Self(rawValue: "invalid_source_usage")
            public static let invalidTaxLocation = Self(rawValue: "invalid_tax_location")
            public static let invoiceNoCustomerLineItems = Self(rawValue: "invoice_no_customer_line_items")
            public static let invoiceNoPaymentMethodTypes = Self(rawValue: "invoice_no_payment_method_types")
            public static let invoiceNoSubscriptionLineItems = Self(rawValue: "invoice_no_subscription_line_items")
            public static let invoiceNotEditable = Self(rawValue: "invoice_not_editable")
            public static let invoiceOnBehalfOfNotEditable = Self(rawValue: "invoice_on_behalf_of_not_editable")
            public static let invoicePaymentIntentRequiresAction = Self(rawValue: "invoice_payment_intent_requires_action")
            public static let invoiceUpcomingNone = Self(rawValue: "invoice_upcoming_none")
            public static let livemodeMismatch = Self(rawValue: "livemode_mismatch")
            public static let lockTimeout = Self(rawValue: "lock_timeout")
            public static let missing = Self(rawValue: "missing")
            public static let noAccount = Self(rawValue: "no_account")
            public static let notAllowedOnStandardAccount = Self(rawValue: "not_allowed_on_standard_account")
            public static let outOfInventory = Self(rawValue: "out_of_inventory")
            public static let ownershipDeclarationNotAllowed = Self(rawValue: "ownership_declaration_not_allowed")
            public static let parameterInvalidEmpty = Self(rawValue: "parameter_invalid_empty")
            public static let parameterInvalidInteger = Self(rawValue: "parameter_invalid_integer")
            public static let parameterInvalidStringBlank = Self(rawValue: "parameter_invalid_string_blank")
            public static let parameterInvalidStringEmpty = Self(rawValue: "parameter_invalid_string_empty")
            public static let parameterMissing = Self(rawValue: "parameter_missing")
            public static let parameterUnknown = Self(rawValue: "parameter_unknown")
            public static let parametersExclusive = Self(rawValue: "parameters_exclusive")
            public static let paymentEvaluationOnApiVersionNotSupported = Self(rawValue: "payment_evaluation_on_api_version_not_supported")
            public static let paymentIntentActionRequired = Self(rawValue: "payment_intent_action_required")
            public static let paymentIntentAuthenticationFailure = Self(rawValue: "payment_intent_authentication_failure")
            public static let paymentIntentIncompatiblePaymentMethod = Self(rawValue: "payment_intent_incompatible_payment_method")
            public static let paymentIntentInvalidParameter = Self(rawValue: "payment_intent_invalid_parameter")
            public static let paymentIntentKonbiniRejectedConfirmationNumber = Self(rawValue: "payment_intent_konbini_rejected_confirmation_number")
            public static let paymentIntentMandateInvalid = Self(rawValue: "payment_intent_mandate_invalid")
            public static let paymentIntentPaymentAttemptExpired = Self(rawValue: "payment_intent_payment_attempt_expired")
            public static let paymentIntentPaymentAttemptFailed = Self(rawValue: "payment_intent_payment_attempt_failed")
            public static let paymentIntentRateLimitExceeded = Self(rawValue: "payment_intent_rate_limit_exceeded")
            public static let paymentIntentUnexpectedState = Self(rawValue: "payment_intent_unexpected_state")
            public static let paymentMethodBankAccountAlreadyVerified = Self(rawValue: "payment_method_bank_account_already_verified")
            public static let paymentMethodBankAccountBlocked = Self(rawValue: "payment_method_bank_account_blocked")
            public static let paymentMethodBillingDetailsAddressMissing = Self(rawValue: "payment_method_billing_details_address_missing")
            public static let paymentMethodConfigurationFailures = Self(rawValue: "payment_method_configuration_failures")
            public static let paymentMethodCurrencyMismatch = Self(rawValue: "payment_method_currency_mismatch")
            public static let paymentMethodCustomerDecline = Self(rawValue: "payment_method_customer_decline")
            public static let paymentMethodInvalidParameter = Self(rawValue: "payment_method_invalid_parameter")
            public static let paymentMethodInvalidParameterTestmode = Self(rawValue: "payment_method_invalid_parameter_testmode")
            public static let paymentMethodMicrodepositFailed = Self(rawValue: "payment_method_microdeposit_failed")
            public static let paymentMethodMicrodepositProcessingError = Self(rawValue: "payment_method_microdeposit_processing_error")
            public static let paymentMethodMicrodepositVerificationAmountsInvalid = Self(
                rawValue: "payment_method_microdeposit_verification_amounts_invalid"
            )
            public static let paymentMethodMicrodepositVerificationAmountsMismatch = Self(
                rawValue: "payment_method_microdeposit_verification_amounts_mismatch"
            )
            public static let paymentMethodMicrodepositVerificationAttemptsExceeded = Self(
                rawValue: "payment_method_microdeposit_verification_attempts_exceeded"
            )
            public static let paymentMethodMicrodepositVerificationDescriptorCodeMismatch = Self(
                rawValue: "payment_method_microdeposit_verification_descriptor_code_mismatch"
            )
            public static let paymentMethodMicrodepositVerificationTimeout = Self(rawValue: "payment_method_microdeposit_verification_timeout")
            public static let paymentMethodNotAvailable = Self(rawValue: "payment_method_not_available")
            public static let paymentMethodProviderDecline = Self(rawValue: "payment_method_provider_decline")
            public static let paymentMethodProviderTimeout = Self(rawValue: "payment_method_provider_timeout")
            public static let paymentMethodRestricted = Self(rawValue: "payment_method_restricted")
            public static let paymentMethodUnactivated = Self(rawValue: "payment_method_unactivated")
            public static let paymentMethodUnexpectedState = Self(rawValue: "payment_method_unexpected_state")
            public static let paymentMethodUnsupportedType = Self(rawValue: "payment_method_unsupported_type")
            public static let payoutReconciliationNotReady = Self(rawValue: "payout_reconciliation_not_ready")
            public static let payoutsLimitExceeded = Self(rawValue: "payouts_limit_exceeded")
            public static let payoutsNotAllowed = Self(rawValue: "payouts_not_allowed")
            public static let platformAccountRequired = Self(rawValue: "platform_account_required")
            public static let platformApiKeyExpired = Self(rawValue: "platform_api_key_expired")
            public static let postalCodeInvalid = Self(rawValue: "postal_code_invalid")
            public static let processingError = Self(rawValue: "processing_error")
            public static let productInactive = Self(rawValue: "product_inactive")
            public static let progressiveOnboardingLimitExceeded = Self(rawValue: "progressive_onboarding_limit_exceeded")
            public static let rateLimit = Self(rawValue: "rate_limit")
            public static let referToCustomer = Self(rawValue: "refer_to_customer")
            public static let refundDisputedPayment = Self(rawValue: "refund_disputed_payment")
            public static let requestBlocked = Self(rawValue: "request_blocked")
            public static let resourceAlreadyExists = Self(rawValue: "resource_already_exists")
            public static let resourceMissing = Self(rawValue: "resource_missing")
            public static let returnIntentAlreadyProcessed = Self(rawValue: "return_intent_already_processed")
            public static let routingNumberInvalid = Self(rawValue: "routing_number_invalid")
            public static let secretKeyRequired = Self(rawValue: "secret_key_required")
            public static let sepaUnsupportedAccount = Self(rawValue: "sepa_unsupported_account")
            public static let servicePeriodCouponWithMeteredTieredItemUnsupported = Self(
                rawValue: "service_period_coupon_with_metered_tiered_item_unsupported"
            )
            public static let setupAttemptFailed = Self(rawValue: "setup_attempt_failed")
            public static let setupIntentAuthenticationFailure = Self(rawValue: "setup_intent_authentication_failure")
            public static let setupIntentInvalidParameter = Self(rawValue: "setup_intent_invalid_parameter")
            public static let setupIntentMandateInvalid = Self(rawValue: "setup_intent_mandate_invalid")
            public static let setupIntentMobileWalletUnsupported = Self(rawValue: "setup_intent_mobile_wallet_unsupported")
            public static let setupIntentSetupAttemptExpired = Self(rawValue: "setup_intent_setup_attempt_expired")
            public static let setupIntentUnexpectedState = Self(rawValue: "setup_intent_unexpected_state")
            public static let shippingAddressInvalid = Self(rawValue: "shipping_address_invalid")
            public static let shippingCalculationFailed = Self(rawValue: "shipping_calculation_failed")
            public static let siretInvalid = Self(rawValue: "siret_invalid")
            public static let skuInactive = Self(rawValue: "sku_inactive")
            public static let smartDisputesNotAvailable = Self(rawValue: "smart_disputes_not_available")
            public static let stateUnsupported = Self(rawValue: "state_unsupported")
            public static let statusTransitionInvalid = Self(rawValue: "status_transition_invalid")
            public static let storerCapabilityMissing = Self(rawValue: "storer_capability_missing")
            public static let storerCapabilityNotActive = Self(rawValue: "storer_capability_not_active")
            public static let stripeTaxInactive = Self(rawValue: "stripe_tax_inactive")
            public static let subscriptionUpdateTrialAfterBillingCycleAnchor = Self(rawValue: "subscription_update_trial_after_billing_cycle_anchor")
            public static let taxIdInvalid = Self(rawValue: "tax_id_invalid")
            public static let taxIdProhibited = Self(rawValue: "tax_id_prohibited")
            public static let taxesCalculationFailed = Self(rawValue: "taxes_calculation_failed")
            public static let terminalLocationCountryUnsupported = Self(rawValue: "terminal_location_country_unsupported")
            public static let terminalReaderBusy = Self(rawValue: "terminal_reader_busy")
            public static let terminalReaderHardwareFault = Self(rawValue: "terminal_reader_hardware_fault")
            public static let terminalReaderInvalidLocationForActivation = Self(rawValue: "terminal_reader_invalid_location_for_activation")
            public static let terminalReaderInvalidLocationForPayment = Self(rawValue: "terminal_reader_invalid_location_for_payment")
            public static let terminalReaderOffline = Self(rawValue: "terminal_reader_offline")
            public static let terminalReaderTimeout = Self(rawValue: "terminal_reader_timeout")
            public static let testmodeChargesOnly = Self(rawValue: "testmode_charges_only")
            public static let threeDSecureAuthenticationNotSupported = Self(rawValue: "three_d_secure_authentication_not_supported")
            public static let threeDSecureAuthenticationUpstreamError = Self(rawValue: "three_d_secure_authentication_upstream_error")
            public static let tlsVersionUnsupported = Self(rawValue: "tls_version_unsupported")
            public static let tokenAlreadyUsed = Self(rawValue: "token_already_used")
            public static let tokenCardNetworkInvalid = Self(rawValue: "token_card_network_invalid")
            public static let tokenInUse = Self(rawValue: "token_in_use")
            public static let transferSourceBalanceParametersMismatch = Self(rawValue: "transfer_source_balance_parameters_mismatch")
            public static let transfersNotAllowed = Self(rawValue: "transfers_not_allowed")
            public static let urlInvalid = Self(rawValue: "url_invalid")
        }

        // swift-format-ignore: DontRepeatTypeInStaticProperties
        /// The type of error returned.
        ///
        /// Stripe adds values over time; one not listed here still decodes, as its ``rawValue``.
        public struct `Type`: RawRepresentable, Codable, Hashable, Sendable {
            public let rawValue: String

            public init(rawValue: String) { self.rawValue = rawValue }

            public static let apiError = Self(rawValue: "api_error")
            public static let cardError = Self(rawValue: "card_error")
            public static let idempotencyError = Self(rawValue: "idempotency_error")
            public static let invalidRequestError = Self(rawValue: "invalid_request_error")
        }
    }
}

// payment_method_options_customer_balance_eu_bank_account
extension Stripe.Shared {
    public struct EuBankTransfer: Codable, Hashable, Sendable {
        /// The desired country code of the bank account information.
        public var country: Country?

        public init(
            country: Country? = nil
        ) {
            self.country = country
        }

        /// The desired country code of the bank account information.
        public enum Country: String, Codable, Hashable, Sendable {
            case BE
            case DE
            case ES
            case FR
            case IE
            case NL
        }
    }
}

// legal_entity_japan_address
extension Stripe.Shared {
    public struct LegalEntityJapanAddress: Codable, Hashable, Sendable {
        /// City/Ward.
        public var city: String?
        /// Two-letter country code (ISO 3166-1 alpha-2).
        public var country: String?
        /// Block/Building number.
        public var line1: String?
        /// Building details.
        public var line2: String?
        /// ZIP or postal code.
        public var postalCode: String?
        /// Prefecture.
        public var state: String?
        /// Town/cho-me.
        public var town: String?

        public init(
            city: String? = nil,
            country: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            town: String? = nil
        ) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

// payment_method_options_mandate_options_pix
extension Stripe.Shared {
    public struct MandateOptions: Codable, Hashable, Sendable {
        /// Amount to be charged for future payments.
        public var amount: Int?
        /// Determines if the amount includes the IOF tax.
        public var amountIncludesIof: AmountIncludesIof?
        /// Type of amount.
        public var amountType: AmountType?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// Date when the mandate expires and no further payments will be charged, in `YYYY-MM-DD`.
        public var endDate: String?
        /// Schedule at which the future payments will be charged.
        public var paymentSchedule: PaymentSchedule?
        /// Subscription name displayed to buyers in their bank app.
        public var reference: String?
        /// Start date of the mandate, in `YYYY-MM-DD`.
        public var startDate: String?

        public init(
            amount: Int? = nil,
            amountIncludesIof: AmountIncludesIof? = nil,
            amountType: AmountType? = nil,
            currency: Stripe.Currency? = nil,
            endDate: String? = nil,
            paymentSchedule: PaymentSchedule? = nil,
            reference: String? = nil,
            startDate: String? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.amountType = amountType
            self.currency = currency
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.reference = reference
            self.startDate = startDate
        }

        /// Determines if the amount includes the IOF tax.
        public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
            case always
            case never
        }

        /// Type of amount.
        public enum AmountType: String, Codable, Hashable, Sendable {
            case fixed
            case maximum
        }

        /// Schedule at which the future payments will be charged.
        public enum PaymentSchedule: String, Codable, Hashable, Sendable {
            case halfyearly
            case monthly
            case quarterly
            case weekly
            case yearly
        }
    }
}

// payment_method_config_biz_payment_method_configuration_details
extension Stripe.Shared {
    public struct PaymentMethodConfigurationDetails: Codable, Hashable, Sendable, Identifiable {
        public typealias ID = String
        public let id: ID
        /// ID of the parent payment method configuration used.
        public var parent: String?

        public init(
            id: ID,
            parent: String? = nil
        ) {
            self.id = id
            self.parent = parent
        }
    }
}

// payment_flows_payment_intent_presentment_details
extension Stripe.Shared {
    public struct PresentmentDetails: Codable, Hashable, Sendable {
        /// Amount intended to be collected by this payment, denominated in `presentment_currency`.
        public var presentmentAmount: Int?
        /// Currency presented to the customer during payment.
        public var presentmentCurrency: String?

        public init(
            presentmentAmount: Int? = nil,
            presentmentCurrency: String? = nil
        ) {
            self.presentmentAmount = presentmentAmount
            self.presentmentCurrency = presentmentCurrency
        }
    }
}

// smor_resource_managed_payments
extension Stripe.Shared {
    public struct SmorResourceManagedPayments: Codable, Hashable, Sendable {
        /// Set to `true` to enable Managed Payments, Stripe's merchant of record solution, for this session.
        public var enabled: Bool?

        public init(
            enabled: Bool? = nil
        ) {
            self.enabled = enabled
        }
    }
}
