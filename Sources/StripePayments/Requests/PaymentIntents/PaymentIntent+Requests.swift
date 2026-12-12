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

extension Stripe.PaymentIntents.PaymentIntent {
    public enum ApplyCustomerBalance {}
    public enum Cancel {}
    public enum Capture {}
    public enum Confirm {}
    public enum Create {}
    public enum IncrementAuthorization {}
    public enum List {}
    public enum Retrieve {}
    public enum Search {}
    public enum Update {}
    public enum VerifyMicrodeposits {}
}

// POST /v1/payment_intents/{intent}/apply_customer_balance
extension Stripe.PaymentIntents.PaymentIntent.ApplyCustomerBalance {
    public struct Request: Codable, Hashable, Sendable {
        /// Amount that you intend to apply to this PaymentIntent from the customer’s cash balance.
        public var amount: Int?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            amount: Int? = nil,
            currency: Stripe.Currency? = nil,
            expand: [String]? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.expand = expand
        }
    }

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}

// POST /v1/payment_intents/{intent}/cancel
extension Stripe.PaymentIntents.PaymentIntent.Cancel {
    public struct Request: Codable, Hashable, Sendable {
        /// Reason for canceling this PaymentIntent.
        public var cancellationReason: CancellationReason?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            cancellationReason: CancellationReason? = nil,
            expand: [String]? = nil
        ) {
            self.cancellationReason = cancellationReason
            self.expand = expand
        }

        public enum CancellationReason: String, Codable, Hashable, Sendable {
            case abandoned
            case duplicate
            case fraudulent
            case requestedByCustomer = "requested_by_customer"
        }
    }

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}

// POST /v1/payment_intents/{intent}/capture
extension Stripe.PaymentIntents.PaymentIntent.Capture {
    public struct Request: Codable, Hashable, Sendable {
        /// Provides industry-specific information about the amount.
        public var amountDetails: AmountDetails?
        /// The amount to capture from the PaymentIntent, which must be less than or equal to the original amount.
        public var amountToCapture: Int?
        /// The amount of the application fee (if any) that will be requested to be applied to the payment and transferred to the.
        public var applicationFeeAmount: Int?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Defaults to `true`.
        public var finalCapture: Bool?
        /// Automations to be run during the PaymentIntent lifecycle.
        public var hooks: Hooks?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// Provides industry-specific information about the charge.
        public var paymentDetails: Stripe.Clearable<PaymentDetails>?
        /// Text that appears on the customer's statement as the statement descriptor for a non-card charge.
        public var statementDescriptor: String?
        /// Provides information about a card charge.
        public var statementDescriptorSuffix: String?
        /// The parameters that you can use to automatically create a transfer after the payment is captured.
        public var transferData: TransferData?

        public init(
            amountDetails: AmountDetails? = nil,
            amountToCapture: Int? = nil,
            applicationFeeAmount: Int? = nil,
            expand: [String]? = nil,
            finalCapture: Bool? = nil,
            hooks: Hooks? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            paymentDetails: Stripe.Clearable<PaymentDetails>? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: TransferData? = nil
        ) {
            self.amountDetails = amountDetails
            self.amountToCapture = amountToCapture
            self.applicationFeeAmount = applicationFeeAmount
            self.expand = expand
            self.finalCapture = finalCapture
            self.hooks = hooks
            self.metadata = metadata
            self.paymentDetails = paymentDetails
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
        }

        /// Provides industry-specific information about the amount.
        public struct AmountDetails: Codable, Hashable, Sendable {
            /// The total discount applied on the transaction represented in the smallest currency unit.
            public var discountAmount: Stripe.Clearable<Int>?
            /// Set to `false` to return arithmetic validation errors in the response without failing the request.
            public var enforceArithmeticValidation: Bool?
            /// A list of line items, each containing information about a product in the PaymentIntent.
            public var lineItems: Stripe.Clearable<[LineItems]>?
            /// Contains information about the shipping portion of the amount.
            public var shipping: Stripe.Clearable<Shipping>?
            /// Contains information about the tax portion of the amount.
            public var tax: Stripe.Clearable<Tax>?

            public init(
                discountAmount: Stripe.Clearable<Int>? = nil,
                enforceArithmeticValidation: Bool? = nil,
                lineItems: Stripe.Clearable<[LineItems]>? = nil,
                shipping: Stripe.Clearable<Shipping>? = nil,
                tax: Stripe.Clearable<Tax>? = nil
            ) {
                self.discountAmount = discountAmount
                self.enforceArithmeticValidation = enforceArithmeticValidation
                self.lineItems = lineItems
                self.shipping = shipping
                self.tax = tax
            }

            public struct LineItems: Codable, Hashable, Sendable {
                /// The discount applied on this line item represented in the smallest currency unit.
                public var discountAmount: Int?
                /// Payment method-specific information for line items.
                public var paymentMethodOptions: PaymentMethodOptions?
                /// The product code of the line item, such as an SKU.
                public var productCode: String?
                /// The product name of the line item.
                public var productName: String
                /// The quantity of items.
                public var quantity: Int
                /// Contains information about the tax on the item.
                public var tax: Tax?
                /// The unit cost of the line item represented in the smallest currency unit.
                public var unitCost: Int
                /// A unit of measure for the line item, such as gallons, feet, meters, etc.
                public var unitOfMeasure: String?

                public init(
                    discountAmount: Int? = nil,
                    paymentMethodOptions: PaymentMethodOptions? = nil,
                    productCode: String? = nil,
                    productName: String,
                    quantity: Int,
                    tax: Tax? = nil,
                    unitCost: Int,
                    unitOfMeasure: String? = nil
                ) {
                    self.discountAmount = discountAmount
                    self.paymentMethodOptions = paymentMethodOptions
                    self.productCode = productCode
                    self.productName = productName
                    self.quantity = quantity
                    self.tax = tax
                    self.unitCost = unitCost
                    self.unitOfMeasure = unitOfMeasure
                }

                /// Payment method-specific information for line items.
                public struct PaymentMethodOptions: Codable, Hashable, Sendable {
                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public var card: Card?
                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public var cardPresent: CardPresent?
                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public var klarna: Klarna?
                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public var paypal: Paypal?

                    public init(
                        card: Card? = nil,
                        cardPresent: CardPresent? = nil,
                        klarna: Klarna? = nil,
                        paypal: Paypal? = nil
                    ) {
                        self.card = card
                        self.cardPresent = cardPresent
                        self.klarna = klarna
                        self.paypal = paypal
                    }

                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public struct Card: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public struct CardPresent: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public struct Klarna: Codable, Hashable, Sendable {
                        /// URL to an image for the product.
                        public var imageUrl: String?
                        /// URL to the product page.
                        public var productUrl: String?
                        /// Unique reference for this line item to correlate it with your system’s internal records.
                        public var reference: String?
                        /// Reference for the subscription this line item is for.
                        public var subscriptionReference: String?

                        public init(
                            imageUrl: String? = nil,
                            productUrl: String? = nil,
                            reference: String? = nil,
                            subscriptionReference: String? = nil
                        ) {
                            self.imageUrl = imageUrl
                            self.productUrl = productUrl
                            self.reference = reference
                            self.subscriptionReference = subscriptionReference
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public struct Paypal: Codable, Hashable, Sendable {
                        /// Type of the line item.
                        public var category: Category?
                        /// Description of the line item.
                        public var description: String?
                        /// The Stripe account ID of the connected account that sells the item.
                        public var soldBy: String?

                        public init(
                            category: Category? = nil,
                            description: String? = nil,
                            soldBy: String? = nil
                        ) {
                            self.category = category
                            self.description = description
                            self.soldBy = soldBy
                        }

                        public enum Category: String, Codable, Hashable, Sendable {
                            case digitalGoods = "digital_goods"
                            case donation
                            case physicalGoods = "physical_goods"
                        }
                    }
                }

                /// Contains information about the tax on the item.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The total amount of tax on a single line item represented in the smallest currency unit.
                    public var totalTaxAmount: Int

                    public init(
                        totalTaxAmount: Int
                    ) {
                        self.totalTaxAmount = totalTaxAmount
                    }
                }
            }

            public struct Shipping: Codable, Hashable, Sendable {
                /// If a physical good is being shipped, the cost of shipping represented in the smallest currency unit.
                public var amount: Stripe.Clearable<Int>?
                /// If a physical good is being shipped, the postal code of where it is being shipped from.
                public var fromPostalCode: String?
                /// If a physical good is being shipped, the postal code of where it is being shipped to.
                public var toPostalCode: String?

                public init(
                    amount: Stripe.Clearable<Int>? = nil,
                    fromPostalCode: String? = nil,
                    toPostalCode: String? = nil
                ) {
                    self.amount = amount
                    self.fromPostalCode = fromPostalCode
                    self.toPostalCode = toPostalCode
                }
            }

            public struct Tax: Codable, Hashable, Sendable {
                /// The total amount of tax on the transaction represented in the smallest currency unit.
                public var totalTaxAmount: Int

                public init(
                    totalTaxAmount: Int
                ) {
                    self.totalTaxAmount = totalTaxAmount
                }
            }
        }

        /// Automations to be run during the PaymentIntent lifecycle.
        public struct Hooks: Codable, Hashable, Sendable {
            /// Arguments passed in automations.
            public var inputs: Inputs?

            public init(
                inputs: Inputs? = nil
            ) {
                self.inputs = inputs
            }

            /// Arguments passed in automations.
            public struct Inputs: Codable, Hashable, Sendable {
                /// Tax arguments for automations.
                public var tax: Tax?

                public init(
                    tax: Tax? = nil
                ) {
                    self.tax = tax
                }

                /// Tax arguments for automations.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The TaxCalculation id.
                    public var calculation: String

                    public init(
                        calculation: String
                    ) {
                        self.calculation = calculation
                    }
                }
            }
        }

        public struct PaymentDetails: Codable, Hashable, Sendable {
            /// Car rental data for this PaymentIntent.
            public var carRentalData: Stripe.Clearable<[CarRentalData]>?
            /// A unique value to identify the customer.
            public var customerReference: String?
            /// Lodging data for this PaymentIntent.
            public var lodgingData: Stripe.Clearable<[LodgingData]>?
            /// A unique value assigned by the business to identify the transaction.
            public var orderReference: String?

            public init(
                carRentalData: Stripe.Clearable<[CarRentalData]>? = nil,
                customerReference: String? = nil,
                lodgingData: Stripe.Clearable<[LodgingData]>? = nil,
                orderReference: String? = nil
            ) {
                self.carRentalData = carRentalData
                self.customerReference = customerReference
                self.lodgingData = lodgingData
                self.orderReference = orderReference
            }

            public struct CarRentalData: Codable, Hashable, Sendable {
                /// Affiliate (such as travel agency) details for the rental.
                public var affiliate: Affiliate?
                /// Booking confirmation number for the car rental.
                public var bookingNumber: String?
                /// Name of the car rental company.
                public var carrierName: String?
                /// Customer service phone number for the car rental company.
                public var customerServicePhoneNumber: String?
                /// Number of days the car is being rented.
                public var daysRented: Int?
                /// Distance details for the rental.
                public var distance: Distance?
                /// List of drivers for the rental.
                public var drivers: [Drivers]?
                /// Drop-off location details.
                public var dropOff: DropOff
                /// Insurance details for the rental.
                public var insurances: [Insurances]?
                /// Indicates if the customer was a no-show.
                public var noShowIndicator: Bool?
                /// Pickup location details.
                public var pickup: Pickup
                /// Name of the person renting the vehicle.
                public var renterName: String?
                /// Total cost breakdown for the rental.
                public var total: Total
                /// Vehicle details for the rental.
                public var vehicle: Vehicle?

                public init(
                    affiliate: Affiliate? = nil,
                    bookingNumber: String? = nil,
                    carrierName: String? = nil,
                    customerServicePhoneNumber: String? = nil,
                    daysRented: Int? = nil,
                    distance: Distance? = nil,
                    drivers: [Drivers]? = nil,
                    dropOff: DropOff,
                    insurances: [Insurances]? = nil,
                    noShowIndicator: Bool? = nil,
                    pickup: Pickup,
                    renterName: String? = nil,
                    total: Total,
                    vehicle: Vehicle? = nil
                ) {
                    self.affiliate = affiliate
                    self.bookingNumber = bookingNumber
                    self.carrierName = carrierName
                    self.customerServicePhoneNumber = customerServicePhoneNumber
                    self.daysRented = daysRented
                    self.distance = distance
                    self.drivers = drivers
                    self.dropOff = dropOff
                    self.insurances = insurances
                    self.noShowIndicator = noShowIndicator
                    self.pickup = pickup
                    self.renterName = renterName
                    self.total = total
                    self.vehicle = vehicle
                }

                /// Affiliate (such as travel agency) details for the rental.
                public struct Affiliate: Codable, Hashable, Sendable {
                    /// Affiliate partner code.
                    public var code: String?
                    /// Name of affiliate partner.
                    public var name: String?

                    public init(
                        code: String? = nil,
                        name: String? = nil
                    ) {
                        self.code = code
                        self.name = name
                    }
                }

                /// Distance details for the rental.
                public struct Distance: Codable, Hashable, Sendable {
                    /// Distance traveled.
                    public var amount: Int
                    /// Unit of measurement for the distance traveled.
                    public var unit: Unit

                    public init(
                        amount: Int,
                        unit: Unit
                    ) {
                        self.amount = amount
                        self.unit = unit
                    }

                    public enum Unit: String, Codable, Hashable, Sendable {
                        case kilometers
                        case miles
                    }
                }

                public struct Drivers: Codable, Hashable, Sendable {
                    /// Driver's date of birth.
                    public var dateOfBirth: DateOfBirth?
                    /// Driver's identification number.
                    public var driverIdentificationNumber: String?
                    /// Driver's tax number.
                    public var driverTaxNumber: String?
                    /// Driver's full name.
                    public var name: String

                    public init(
                        dateOfBirth: DateOfBirth? = nil,
                        driverIdentificationNumber: String? = nil,
                        driverTaxNumber: String? = nil,
                        name: String
                    ) {
                        self.dateOfBirth = dateOfBirth
                        self.driverIdentificationNumber = driverIdentificationNumber
                        self.driverTaxNumber = driverTaxNumber
                        self.name = name
                    }

                    /// Driver's date of birth.
                    public struct DateOfBirth: Codable, Hashable, Sendable {
                        /// Day of birth (1-31).
                        public var day: Int
                        /// Month of birth (1-12).
                        public var month: Int
                        /// Year of birth (must be greater than 1900).
                        public var year: Int

                        public init(
                            day: Int,
                            month: Int,
                            year: Int
                        ) {
                            self.day = day
                            self.month = month
                            self.year = year
                        }
                    }
                }

                /// Drop-off location details.
                public struct DropOff: Codable, Hashable, Sendable {
                    /// Address of the rental location.
                    public var address: Address
                    /// Location name.
                    public var locationName: String?
                    /// Timestamp for the location.
                    public var time: Date

                    public init(
                        address: Address,
                        locationName: String? = nil,
                        time: Date
                    ) {
                        self.address = address
                        self.locationName = locationName
                        self.time = time
                    }

                    /// Address of the rental location.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                public struct Insurances: Codable, Hashable, Sendable {
                    /// Amount of the insurance coverage in cents.
                    public var amount: Int
                    /// Currency of the insurance amount.
                    public var currency: Stripe.Currency?
                    /// Name of the insurance company.
                    public var insuranceCompanyName: String?
                    /// Type of insurance coverage.
                    public var insuranceType: InsuranceType

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        insuranceCompanyName: String? = nil,
                        insuranceType: InsuranceType
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.insuranceCompanyName = insuranceCompanyName
                        self.insuranceType = insuranceType
                    }

                    public enum InsuranceType: String, Codable, Hashable, Sendable {
                        case liabilitySupplement = "liability_supplement"
                        case lossDamageWaiver = "loss_damage_waiver"
                        case other
                        case partialDamageWaiver = "partial_damage_waiver"
                        case personalAccident = "personal_accident"
                        case personalEffects = "personal_effects"
                    }
                }

                /// Pickup location details.
                public struct Pickup: Codable, Hashable, Sendable {
                    /// Address of the rental location.
                    public var address: Address
                    /// Location name.
                    public var locationName: String?
                    /// Timestamp for the location.
                    public var time: Date

                    public init(
                        address: Address,
                        locationName: String? = nil,
                        time: Date
                    ) {
                        self.address = address
                        self.locationName = locationName
                        self.time = time
                    }

                    /// Address of the rental location.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                /// Total cost breakdown for the rental.
                public struct Total: Codable, Hashable, Sendable {
                    /// Total amount in cents.
                    public var amount: Int
                    /// Currency of the amount.
                    public var currency: Stripe.Currency?
                    /// Discount details for the rental.
                    public var discounts: Discounts?
                    /// Additional charges for the rental.
                    public var extraCharges: [ExtraCharges]?
                    /// Rate per unit for the rental.
                    public var ratePerUnit: Int?
                    /// Unit of measurement for the rate.
                    public var rateUnit: RateUnit?
                    /// Tax breakdown for the rental.
                    public var tax: Tax?

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        discounts: Discounts? = nil,
                        extraCharges: [ExtraCharges]? = nil,
                        ratePerUnit: Int? = nil,
                        rateUnit: RateUnit? = nil,
                        tax: Tax? = nil
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.discounts = discounts
                        self.extraCharges = extraCharges
                        self.ratePerUnit = ratePerUnit
                        self.rateUnit = rateUnit
                        self.tax = tax
                    }

                    public enum RateUnit: String, Codable, Hashable, Sendable {
                        case days
                        case kilometers
                        case miles
                        case months
                        case weeks
                    }

                    /// Discount details for the rental.
                    public struct Discounts: Codable, Hashable, Sendable {
                        /// Corporate client discount code.
                        public var corporateClientCode: String?
                        /// Coupon code applied to the rental.
                        public var coupon: String?
                        /// Maximum number of free miles or kilometers included.
                        public var maximumFreeMilesOrKilometers: Int?

                        public init(
                            corporateClientCode: String? = nil,
                            coupon: String? = nil,
                            maximumFreeMilesOrKilometers: Int? = nil
                        ) {
                            self.corporateClientCode = corporateClientCode
                            self.coupon = coupon
                            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
                        }
                    }

                    public struct ExtraCharges: Codable, Hashable, Sendable {
                        /// Amount of the extra charge in cents.
                        public var amount: Int
                        /// Type of extra charge.
                        public var `type`: Type

                        public init(
                            amount: Int,
                            `type`: Type
                        ) {
                            self.amount = amount
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case extraMileage = "extra_mileage"
                            case gas
                            case gps
                            case lateCharge = "late_charge"
                            case oneWayDropOff = "one_way_drop_off"
                            case other
                            case parking
                            case phone
                            case regularMileage = "regular_mileage"
                            case towing
                        }
                    }

                    /// Tax breakdown for the rental.
                    public struct Tax: Codable, Hashable, Sendable {
                        /// Indicates if the transaction is tax exempt.
                        public var taxExemptIndicator: Bool?
                        /// Array of tax details.
                        public var taxItems: [TaxItems]?

                        public init(
                            taxExemptIndicator: Bool? = nil,
                            taxItems: [TaxItems]? = nil
                        ) {
                            self.taxExemptIndicator = taxExemptIndicator
                            self.taxItems = taxItems
                        }

                        public struct TaxItems: Codable, Hashable, Sendable {
                            /// Tax amount.
                            public var amount: Int?
                            /// Tax rate applied.
                            public var rate: Int?
                            /// Type of tax applied.
                            public var `type`: String?

                            public init(
                                amount: Int? = nil,
                                rate: Int? = nil,
                                `type`: String? = nil
                            ) {
                                self.amount = amount
                                self.rate = rate
                                self.`type` = `type`
                            }
                        }
                    }
                }

                /// Vehicle details for the rental.
                public struct Vehicle: Codable, Hashable, Sendable {
                    /// Make of the rental vehicle.
                    public var make: String?
                    /// Model of the rental vehicle.
                    public var model: String?
                    /// Odometer reading at the time of rental.
                    public var odometer: Int?
                    /// Type of the rental vehicle.
                    public var `type`: Type?
                    /// Class of the rental vehicle.
                    public var vehicleClass: VehicleClass?
                    /// Vehicle identification number (VIN).
                    public var vehicleIdentificationNumber: String?

                    public init(
                        make: String? = nil,
                        model: String? = nil,
                        odometer: Int? = nil,
                        `type`: Type? = nil,
                        vehicleClass: VehicleClass? = nil,
                        vehicleIdentificationNumber: String? = nil
                    ) {
                        self.make = make
                        self.model = model
                        self.odometer = odometer
                        self.`type` = `type`
                        self.vehicleClass = vehicleClass
                        self.vehicleIdentificationNumber = vehicleIdentificationNumber
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case cargoVan = "cargo_van"
                        case compact
                        case economy
                        case exotic
                        case exoticSuv = "exotic_suv"
                        case fifteenPassengerVan = "fifteen_passenger_van"
                        case fourWheelDrive = "four_wheel_drive"
                        case fullSize = "full_size"
                        case intermediate
                        case largeSuv = "large_suv"
                        case largeTruck = "large_truck"
                        case luxury
                        case mediumSuv = "medium_suv"
                        case midsize
                        case mini
                        case minivan
                        case miscellaneous
                        case moped
                        case movingVan = "moving_van"
                        case premium
                        case regular
                        case smallMediumTruck = "small_medium_truck"
                        case smallSuv = "small_suv"
                        case special
                        case standard
                        case stretch
                        case subcompact
                        case taxi
                        case twelveFootTruck = "twelve_foot_truck"
                        case twelvePassengerVan = "twelve_passenger_van"
                        case twentyFootTruck = "twenty_foot_truck"
                        case twentyFourFootTruck = "twenty_four_foot_truck"
                        case twentySixFootTruck = "twenty_six_foot_truck"
                        case unique
                    }

                    public enum VehicleClass: String, Codable, Hashable, Sendable {
                        case business
                        case economy
                        case firstClass = "first_class"
                        case premiumEconomy = "premium_economy"
                    }
                }
            }

            public struct LodgingData: Codable, Hashable, Sendable {
                /// Accommodation details for the lodging.
                public var accommodation: Accommodation?
                /// Affiliate details if applicable.
                public var affiliate: Affiliate?
                /// Booking confirmation number for the lodging.
                public var bookingNumber: String?
                /// Check-in date.
                public var checkinAt: Date
                /// Check-out date.
                public var checkoutAt: Date
                /// Customer service phone number for the lodging company.
                public var customerServicePhoneNumber: String?
                /// Whether the lodging is compliant with any hotel fire safety regulations.
                public var fireSafetyActComplianceIndicator: Bool?
                /// List of guests for the lodging.
                public var guests: [Guests]?
                /// Host details for the lodging.
                public var host: Host?
                /// List of insurances for the lodging.
                public var insurances: [Insurances]?
                /// Whether the renter is a no-show.
                public var noShowIndicator: Bool?
                /// Renter ID number for the lodging.
                public var renterIdNumber: String?
                /// Renter name for the lodging.
                public var renterName: String?
                /// Total details for the lodging.
                public var total: Total

                public init(
                    accommodation: Accommodation? = nil,
                    affiliate: Affiliate? = nil,
                    bookingNumber: String? = nil,
                    checkinAt: Date,
                    checkoutAt: Date,
                    customerServicePhoneNumber: String? = nil,
                    fireSafetyActComplianceIndicator: Bool? = nil,
                    guests: [Guests]? = nil,
                    host: Host? = nil,
                    insurances: [Insurances]? = nil,
                    noShowIndicator: Bool? = nil,
                    renterIdNumber: String? = nil,
                    renterName: String? = nil,
                    total: Total
                ) {
                    self.accommodation = accommodation
                    self.affiliate = affiliate
                    self.bookingNumber = bookingNumber
                    self.checkinAt = checkinAt
                    self.checkoutAt = checkoutAt
                    self.customerServicePhoneNumber = customerServicePhoneNumber
                    self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
                    self.guests = guests
                    self.host = host
                    self.insurances = insurances
                    self.noShowIndicator = noShowIndicator
                    self.renterIdNumber = renterIdNumber
                    self.renterName = renterName
                    self.total = total
                }

                /// Accommodation details for the lodging.
                public struct Accommodation: Codable, Hashable, Sendable {
                    /// Type of accommodation.
                    public var accommodationType: AccommodationType?
                    /// Bed type.
                    public var bedType: String?
                    /// Daily accommodation rate in cents.
                    public var dailyRateAmount: Int?
                    /// Number of nights.
                    public var nights: Int?
                    /// Number of rooms, cabanas, apartments, and so on.
                    public var numberOfRooms: Int?
                    /// Rate type.
                    public var rateType: String?
                    /// Whether smoking is allowed.
                    public var smokingIndicator: Bool?

                    public init(
                        accommodationType: AccommodationType? = nil,
                        bedType: String? = nil,
                        dailyRateAmount: Int? = nil,
                        nights: Int? = nil,
                        numberOfRooms: Int? = nil,
                        rateType: String? = nil,
                        smokingIndicator: Bool? = nil
                    ) {
                        self.accommodationType = accommodationType
                        self.bedType = bedType
                        self.dailyRateAmount = dailyRateAmount
                        self.nights = nights
                        self.numberOfRooms = numberOfRooms
                        self.rateType = rateType
                        self.smokingIndicator = smokingIndicator
                    }

                    public enum AccommodationType: String, Codable, Hashable, Sendable {
                        case apartment
                        case cabana
                        case house
                        case penthouse
                        case room
                        case standard
                        case suite
                        case villa
                    }
                }

                /// Affiliate details if applicable.
                public struct Affiliate: Codable, Hashable, Sendable {
                    /// Affiliate partner code.
                    public var code: String?
                    /// Affiliate partner name.
                    public var name: String?

                    public init(
                        code: String? = nil,
                        name: String? = nil
                    ) {
                        self.code = code
                        self.name = name
                    }
                }

                public struct Guests: Codable, Hashable, Sendable {
                    /// Guest's full name.
                    public var name: String

                    public init(
                        name: String
                    ) {
                        self.name = name
                    }
                }

                /// Host details for the lodging.
                public struct Host: Codable, Hashable, Sendable {
                    /// Address of the host.
                    public var address: Address?
                    /// Host's country of domicile.
                    public var countryOfDomicile: String?
                    /// Reference number for the host.
                    public var hostReference: String?
                    /// Type of host.
                    public var hostType: HostType?
                    /// Name of the lodging property or host.
                    public var name: String?
                    /// Total number of reservations for the host.
                    public var numberOfReservations: Int?
                    /// Property phone number.
                    public var propertyPhoneNumber: String?
                    /// Host's registration date.
                    public var registeredAt: Date?

                    public init(
                        address: Address? = nil,
                        countryOfDomicile: String? = nil,
                        hostReference: String? = nil,
                        hostType: HostType? = nil,
                        name: String? = nil,
                        numberOfReservations: Int? = nil,
                        propertyPhoneNumber: String? = nil,
                        registeredAt: Date? = nil
                    ) {
                        self.address = address
                        self.countryOfDomicile = countryOfDomicile
                        self.hostReference = hostReference
                        self.hostType = hostType
                        self.name = name
                        self.numberOfReservations = numberOfReservations
                        self.propertyPhoneNumber = propertyPhoneNumber
                        self.registeredAt = registeredAt
                    }

                    public enum HostType: String, Codable, Hashable, Sendable {
                        case hostel
                        case hotel
                        case owner
                        case rentalAgency = "rental_agency"
                    }

                    /// Address of the host.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                public struct Insurances: Codable, Hashable, Sendable {
                    /// Price of the insurance coverage in cents.
                    public var amount: Int
                    /// Currency of the insurance amount.
                    public var currency: Stripe.Currency?
                    /// Name of the insurance company.
                    public var insuranceCompanyName: String?
                    /// Type of insurance coverage.
                    public var insuranceType: InsuranceType

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        insuranceCompanyName: String? = nil,
                        insuranceType: InsuranceType
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.insuranceCompanyName = insuranceCompanyName
                        self.insuranceType = insuranceType
                    }

                    public enum InsuranceType: String, Codable, Hashable, Sendable {
                        case bankruptcy
                        case cancelation
                        case emergency
                        case medical
                    }
                }

                /// Total details for the lodging.
                public struct Total: Codable, Hashable, Sendable {
                    /// Total price of the lodging reservation in cents.
                    public var amount: Int
                    /// Cash advances in cents.
                    public var cashAdvances: Int?
                    /// Currency of the total amount.
                    public var currency: Stripe.Currency?
                    /// Discount details for the lodging.
                    public var discounts: Discounts?
                    /// Additional charges for the lodging.
                    public var extraCharges: [ExtraCharges]?
                    /// Prepaid amount in cents.
                    public var prepaidAmount: Int?
                    /// Tax breakdown for the lodging reservation.
                    public var tax: Tax?

                    public init(
                        amount: Int,
                        cashAdvances: Int? = nil,
                        currency: Stripe.Currency? = nil,
                        discounts: Discounts? = nil,
                        extraCharges: [ExtraCharges]? = nil,
                        prepaidAmount: Int? = nil,
                        tax: Tax? = nil
                    ) {
                        self.amount = amount
                        self.cashAdvances = cashAdvances
                        self.currency = currency
                        self.discounts = discounts
                        self.extraCharges = extraCharges
                        self.prepaidAmount = prepaidAmount
                        self.tax = tax
                    }

                    /// Discount details for the lodging.
                    public struct Discounts: Codable, Hashable, Sendable {
                        /// Corporate client discount code.
                        public var corporateClientCode: String?
                        /// Coupon code.
                        public var coupon: String?

                        public init(
                            corporateClientCode: String? = nil,
                            coupon: String? = nil
                        ) {
                            self.corporateClientCode = corporateClientCode
                            self.coupon = coupon
                        }
                    }

                    public struct ExtraCharges: Codable, Hashable, Sendable {
                        /// Amount of the extra charge in cents.
                        public var amount: Int?
                        /// Type of extra charge.
                        public var `type`: Type?

                        public init(
                            amount: Int? = nil,
                            `type`: Type? = nil
                        ) {
                            self.amount = amount
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case giftShop = "gift_shop"
                            case laundry
                            case miniBar = "mini_bar"
                            case other
                            case phone
                            case restaurant
                        }
                    }

                    /// Tax breakdown for the lodging reservation.
                    public struct Tax: Codable, Hashable, Sendable {
                        /// Indicates whether the transaction is tax exempt.
                        public var taxExemptIndicator: Bool?
                        /// Tax details.
                        public var taxItems: [TaxItems]?

                        public init(
                            taxExemptIndicator: Bool? = nil,
                            taxItems: [TaxItems]? = nil
                        ) {
                            self.taxExemptIndicator = taxExemptIndicator
                            self.taxItems = taxItems
                        }

                        public struct TaxItems: Codable, Hashable, Sendable {
                            /// Tax amount in cents.
                            public var amount: Int?
                            /// Tax rate.
                            public var rate: Int?
                            /// Type of tax applied.
                            public var `type`: String?

                            public init(
                                amount: Int? = nil,
                                rate: Int? = nil,
                                `type`: String? = nil
                            ) {
                                self.amount = amount
                                self.rate = rate
                                self.`type` = `type`
                            }
                        }
                    }
                }
            }
        }

        /// The parameters that you can use to automatically create a transfer after the payment is captured.
        public struct TransferData: Codable, Hashable, Sendable {
            /// The amount that will be transferred automatically when a charge succeeds.
            public var amount: Int?

            public init(
                amount: Int? = nil
            ) {
                self.amount = amount
            }
        }
    }

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}

// POST /v1/payment_intents/{intent}/confirm
extension Stripe.PaymentIntents.PaymentIntent.Confirm {
    public struct Request: Codable, Hashable, Sendable {
        /// The list of payment method types allowed for use with this payment.
        public var allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]?
        /// Provides industry-specific information about the amount.
        public var amountDetails: Stripe.Clearable<AmountDetails>?
        /// Amount to confirm on the PaymentIntent.
        public var amountToConfirm: Int?
        /// Controls when the funds will be captured from the customer's account.
        public var captureMethod: CaptureMethod?
        /// ID of the ConfirmationToken used to confirm this PaymentIntent.
        public var confirmationToken: String?
        /// Set to `true` to fail the payment attempt if the PaymentIntent transitions into `requires_action`.
        public var errorOnRequiresAction: Bool?
        /// The list of payment method types to exclude from use with this payment.
        public var excludedPaymentMethodTypes: Stripe.Clearable<[ExcludedPaymentMethodTypes]>?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Automations to be run during the PaymentIntent lifecycle.
        public var hooks: Hooks?
        /// ID of the mandate that's used for this payment.
        public var mandate: String?
        public var mandateData: Stripe.Clearable<MandateData>?
        /// Set to `true` to indicate that the customer isn't in your checkout flow during this payment attempt and can't.
        public var offSession: OffSession?
        /// Provides industry-specific information about the charge.
        public var paymentDetails: Stripe.Clearable<PaymentDetails>?
        /// The ID of a PaymentMethod to attach to this PaymentIntent.
        public var paymentMethod: String?
        /// If provided, this hash will be used to create a PaymentMethod.
        public var paymentMethodData: PaymentMethodData?
        /// Payment method-specific configuration for this PaymentIntent.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// Options to configure Radar.
        public var radarOptions: RadarOptions?
        /// Email address that the receipt for the resulting payment will be sent to.
        public var receiptEmail: String?
        /// The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app.
        public var returnUrl: String?
        /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
        public var setupFutureUsage: SetupFutureUsage?
        /// Shipping information for this PaymentIntent.
        public var shipping: Stripe.Clearable<Shipping>?
        /// Set to `true` when confirming server-side and using Stripe.js, iOS, or Android client-side SDKs to handle the next.
        public var useStripeSdk: Bool?

        public init(
            allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]? = nil,
            amountDetails: Stripe.Clearable<AmountDetails>? = nil,
            amountToConfirm: Int? = nil,
            captureMethod: CaptureMethod? = nil,
            confirmationToken: String? = nil,
            errorOnRequiresAction: Bool? = nil,
            excludedPaymentMethodTypes: Stripe.Clearable<[ExcludedPaymentMethodTypes]>? = nil,
            expand: [String]? = nil,
            hooks: Hooks? = nil,
            mandate: String? = nil,
            mandateData: Stripe.Clearable<MandateData>? = nil,
            offSession: OffSession? = nil,
            paymentDetails: Stripe.Clearable<PaymentDetails>? = nil,
            paymentMethod: String? = nil,
            paymentMethodData: PaymentMethodData? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            radarOptions: RadarOptions? = nil,
            receiptEmail: String? = nil,
            returnUrl: String? = nil,
            setupFutureUsage: SetupFutureUsage? = nil,
            shipping: Stripe.Clearable<Shipping>? = nil,
            useStripeSdk: Bool? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amountDetails = amountDetails
            self.amountToConfirm = amountToConfirm
            self.captureMethod = captureMethod
            self.confirmationToken = confirmationToken
            self.errorOnRequiresAction = errorOnRequiresAction
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.hooks = hooks
            self.mandate = mandate
            self.mandateData = mandateData
            self.offSession = offSession
            self.paymentDetails = paymentDetails
            self.paymentMethod = paymentMethod
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.radarOptions = radarOptions
            self.receiptEmail = receiptEmail
            self.returnUrl = returnUrl
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.useStripeSdk = useStripeSdk
        }

        public enum AllowedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case acssDebit = "acss_debit"
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case amazonPay = "amazon_pay"
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case bokuPromptpay = "boku_promptpay"
            case boleto
            case capchasePay = "capchase_pay"
            case card
            case cardPresent = "card_present"
            case cashapp
            case checkScan = "check_scan"
            case clickToPay = "click_to_pay"
            case crypto
            case customerBalance = "customer_balance"
            case demoPay = "demo_pay"
            case duitnow
            case dummyAuthPush = "dummy_auth_push"
            case dummyPassthroughCard = "dummy_passthrough_card"
            case edenred
            case eps
            case fpx
            case gcash
            case getbalance
            case giftCard = "gift_card"
            case giropay
            case gopay
            case grabpay
            case idBankTransfer = "id_bank_transfer"
            case ideal
            case interacPresent = "interac_present"
            case kakaoPay = "kakao_pay"
            case klarna
            case knet
            case konbini
            case krCard = "kr_card"
            case krMarket = "kr_market"
            case kriya
            case link
            case mbWay = "mb_way"
            case mobilepay
            case momo
            case mondu
            case multibanco
            case naverPay = "naver_pay"
            case netbanking
            case ngBank = "ng_bank"
            case ngBankTransfer = "ng_bank_transfer"
            case ngCard = "ng_card"
            case ngMarket = "ng_market"
            case ngUssd = "ng_ussd"
            case ngWallet = "ng_wallet"
            case nzBankAccount = "nz_bank_account"
            case octopus
            case oxxo
            case p24
            case paperCheck = "paper_check"
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case qris
            case rechnung
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case shopPay = "shop_pay"
            case shopeepay
            case sofort
            case southKoreaMarket = "south_korea_market"
            case stripeBalance = "stripe_balance"
            case sunbit
            case swish
            case tamara
            case testPay = "test_pay"
            case touchNGo = "touch_n_go"
            case truemoney
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case usCashVoucher = "us_cash_voucher"
            case vipps
            case wechatPay = "wechat_pay"
            case wero
            case zip
        }

        public enum CaptureMethod: String, Codable, Hashable, Sendable {
            case automatic
            case automaticAsync = "automatic_async"
            case manual
        }

        public enum ExcludedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case acssDebit = "acss_debit"
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case amazonPay = "amazon_pay"
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case boleto
            case card
            case cashapp
            case crypto
            case customerBalance = "customer_balance"
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case kakaoPay = "kakao_pay"
            case klarna
            case konbini
            case krCard = "kr_card"
            case mbWay = "mb_way"
            case mobilepay
            case multibanco
            case naverPay = "naver_pay"
            case nzBankAccount = "nz_bank_account"
            case oxxo
            case p24
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case sofort
            case sunbit
            case swish
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case wechatPay = "wechat_pay"
            case zip
        }

        public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
            case value = ""
            case offSession = "off_session"
            case onSession = "on_session"
        }

        public struct AmountDetails: Codable, Hashable, Sendable {
            /// The total discount applied on the transaction represented in the smallest currency unit.
            public var discountAmount: Stripe.Clearable<Int>?
            /// Set to `false` to return arithmetic validation errors in the response without failing the request.
            public var enforceArithmeticValidation: Bool?
            /// A list of line items, each containing information about a product in the PaymentIntent.
            public var lineItems: Stripe.Clearable<[LineItems]>?
            /// Contains information about the shipping portion of the amount.
            public var shipping: Stripe.Clearable<Shipping>?
            /// Contains information about the tax portion of the amount.
            public var tax: Stripe.Clearable<Tax>?

            public init(
                discountAmount: Stripe.Clearable<Int>? = nil,
                enforceArithmeticValidation: Bool? = nil,
                lineItems: Stripe.Clearable<[LineItems]>? = nil,
                shipping: Stripe.Clearable<Shipping>? = nil,
                tax: Stripe.Clearable<Tax>? = nil
            ) {
                self.discountAmount = discountAmount
                self.enforceArithmeticValidation = enforceArithmeticValidation
                self.lineItems = lineItems
                self.shipping = shipping
                self.tax = tax
            }

            public struct LineItems: Codable, Hashable, Sendable {
                /// The discount applied on this line item represented in the smallest currency unit.
                public var discountAmount: Int?
                /// Payment method-specific information for line items.
                public var paymentMethodOptions: PaymentMethodOptions?
                /// The product code of the line item, such as an SKU.
                public var productCode: String?
                /// The product name of the line item.
                public var productName: String
                /// The quantity of items.
                public var quantity: Int
                /// Contains information about the tax on the item.
                public var tax: Tax?
                /// The unit cost of the line item represented in the smallest currency unit.
                public var unitCost: Int
                /// A unit of measure for the line item, such as gallons, feet, meters, etc.
                public var unitOfMeasure: String?

                public init(
                    discountAmount: Int? = nil,
                    paymentMethodOptions: PaymentMethodOptions? = nil,
                    productCode: String? = nil,
                    productName: String,
                    quantity: Int,
                    tax: Tax? = nil,
                    unitCost: Int,
                    unitOfMeasure: String? = nil
                ) {
                    self.discountAmount = discountAmount
                    self.paymentMethodOptions = paymentMethodOptions
                    self.productCode = productCode
                    self.productName = productName
                    self.quantity = quantity
                    self.tax = tax
                    self.unitCost = unitCost
                    self.unitOfMeasure = unitOfMeasure
                }

                /// Payment method-specific information for line items.
                public struct PaymentMethodOptions: Codable, Hashable, Sendable {
                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public var card: Card?
                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public var cardPresent: CardPresent?
                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public var klarna: Klarna?
                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public var paypal: Paypal?

                    public init(
                        card: Card? = nil,
                        cardPresent: CardPresent? = nil,
                        klarna: Klarna? = nil,
                        paypal: Paypal? = nil
                    ) {
                        self.card = card
                        self.cardPresent = cardPresent
                        self.klarna = klarna
                        self.paypal = paypal
                    }

                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public struct Card: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public struct CardPresent: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public struct Klarna: Codable, Hashable, Sendable {
                        /// URL to an image for the product.
                        public var imageUrl: String?
                        /// URL to the product page.
                        public var productUrl: String?
                        /// Unique reference for this line item to correlate it with your system’s internal records.
                        public var reference: String?
                        /// Reference for the subscription this line item is for.
                        public var subscriptionReference: String?

                        public init(
                            imageUrl: String? = nil,
                            productUrl: String? = nil,
                            reference: String? = nil,
                            subscriptionReference: String? = nil
                        ) {
                            self.imageUrl = imageUrl
                            self.productUrl = productUrl
                            self.reference = reference
                            self.subscriptionReference = subscriptionReference
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public struct Paypal: Codable, Hashable, Sendable {
                        /// Type of the line item.
                        public var category: Category?
                        /// Description of the line item.
                        public var description: String?
                        /// The Stripe account ID of the connected account that sells the item.
                        public var soldBy: String?

                        public init(
                            category: Category? = nil,
                            description: String? = nil,
                            soldBy: String? = nil
                        ) {
                            self.category = category
                            self.description = description
                            self.soldBy = soldBy
                        }

                        public enum Category: String, Codable, Hashable, Sendable {
                            case digitalGoods = "digital_goods"
                            case donation
                            case physicalGoods = "physical_goods"
                        }
                    }
                }

                /// Contains information about the tax on the item.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The total amount of tax on a single line item represented in the smallest currency unit.
                    public var totalTaxAmount: Int

                    public init(
                        totalTaxAmount: Int
                    ) {
                        self.totalTaxAmount = totalTaxAmount
                    }
                }
            }

            public struct Shipping: Codable, Hashable, Sendable {
                /// If a physical good is being shipped, the cost of shipping represented in the smallest currency unit.
                public var amount: Stripe.Clearable<Int>?
                /// If a physical good is being shipped, the postal code of where it is being shipped from.
                public var fromPostalCode: String?
                /// If a physical good is being shipped, the postal code of where it is being shipped to.
                public var toPostalCode: String?

                public init(
                    amount: Stripe.Clearable<Int>? = nil,
                    fromPostalCode: String? = nil,
                    toPostalCode: String? = nil
                ) {
                    self.amount = amount
                    self.fromPostalCode = fromPostalCode
                    self.toPostalCode = toPostalCode
                }
            }

            public struct Tax: Codable, Hashable, Sendable {
                /// The total amount of tax on the transaction represented in the smallest currency unit.
                public var totalTaxAmount: Int

                public init(
                    totalTaxAmount: Int
                ) {
                    self.totalTaxAmount = totalTaxAmount
                }
            }
        }

        /// Automations to be run during the PaymentIntent lifecycle.
        public struct Hooks: Codable, Hashable, Sendable {
            /// Arguments passed in automations.
            public var inputs: Inputs?

            public init(
                inputs: Inputs? = nil
            ) {
                self.inputs = inputs
            }

            /// Arguments passed in automations.
            public struct Inputs: Codable, Hashable, Sendable {
                /// Tax arguments for automations.
                public var tax: Tax?

                public init(
                    tax: Tax? = nil
                ) {
                    self.tax = tax
                }

                /// Tax arguments for automations.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The TaxCalculation id.
                    public var calculation: String

                    public init(
                        calculation: String
                    ) {
                        self.calculation = calculation
                    }
                }
            }
        }

        public struct MandateData: Codable, Hashable, Sendable {
            /// This hash contains details about the customer acceptance of the Mandate.
            public var customerAcceptance: CustomerAcceptance

            public init(
                customerAcceptance: CustomerAcceptance
            ) {
                self.customerAcceptance = customerAcceptance
            }

            /// This hash contains details about the customer acceptance of the Mandate.
            public struct CustomerAcceptance: Codable, Hashable, Sendable {
                /// The time at which the customer accepted the Mandate.
                public var acceptedAt: Date?
                /// If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
                public var offline: Offline?
                /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
                public var online: Online?
                /// The type of customer acceptance information included with the Mandate.
                public var `type`: Type

                public init(
                    acceptedAt: Date? = nil,
                    offline: Offline? = nil,
                    online: Online? = nil,
                    `type`: Type
                ) {
                    self.acceptedAt = acceptedAt
                    self.offline = offline
                    self.online = online
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case offline
                    case online
                }

                /// If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
                public struct Offline: Codable, Hashable, Sendable {
                    public init() {}
                }

                /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
                public struct Online: Codable, Hashable, Sendable {
                    /// The IP address from which the Mandate was accepted by the customer.
                    public var ipAddress: String
                    /// The user agent of the browser from which the Mandate was accepted by the customer.
                    public var userAgent: String

                    public init(
                        ipAddress: String,
                        userAgent: String
                    ) {
                        self.ipAddress = ipAddress
                        self.userAgent = userAgent
                    }
                }
            }
        }

        /// Set to `true` to indicate that the customer isn't in your checkout flow during this payment attempt and can't.
        public enum OffSession: Codable, Hashable, Sendable {
            case value(Bool)
            case oneOff
            case recurring

            public init(from decoder: any Decoder) throws {
                let container = try decoder.singleValueContainer()
                if let value = try? container.decode(Bool.self) {
                    self = .value(value)
                    return
                }
                switch try container.decode(String.self) {
                case "one_off": self = .oneOff
                case "recurring": self = .recurring
                case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                }
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                switch self {
                case .value(let value): try container.encode(value)
                case .oneOff: try container.encode("one_off")
                case .recurring: try container.encode("recurring")
                }
            }
        }

        public struct PaymentDetails: Codable, Hashable, Sendable {
            /// Car rental data for this PaymentIntent.
            public var carRentalData: Stripe.Clearable<[CarRentalData]>?
            /// A unique value to identify the customer.
            public var customerReference: String?
            /// Lodging data for this PaymentIntent.
            public var lodgingData: Stripe.Clearable<[LodgingData]>?
            /// A unique value assigned by the business to identify the transaction.
            public var orderReference: String?

            public init(
                carRentalData: Stripe.Clearable<[CarRentalData]>? = nil,
                customerReference: String? = nil,
                lodgingData: Stripe.Clearable<[LodgingData]>? = nil,
                orderReference: String? = nil
            ) {
                self.carRentalData = carRentalData
                self.customerReference = customerReference
                self.lodgingData = lodgingData
                self.orderReference = orderReference
            }

            public struct CarRentalData: Codable, Hashable, Sendable {
                /// Affiliate (such as travel agency) details for the rental.
                public var affiliate: Affiliate?
                /// Booking confirmation number for the car rental.
                public var bookingNumber: String?
                /// Name of the car rental company.
                public var carrierName: String?
                /// Customer service phone number for the car rental company.
                public var customerServicePhoneNumber: String?
                /// Number of days the car is being rented.
                public var daysRented: Int?
                /// Distance details for the rental.
                public var distance: Distance?
                /// List of drivers for the rental.
                public var drivers: [Drivers]?
                /// Drop-off location details.
                public var dropOff: DropOff
                /// Insurance details for the rental.
                public var insurances: [Insurances]?
                /// Indicates if the customer was a no-show.
                public var noShowIndicator: Bool?
                /// Pickup location details.
                public var pickup: Pickup
                /// Name of the person renting the vehicle.
                public var renterName: String?
                /// Total cost breakdown for the rental.
                public var total: Total
                /// Vehicle details for the rental.
                public var vehicle: Vehicle?

                public init(
                    affiliate: Affiliate? = nil,
                    bookingNumber: String? = nil,
                    carrierName: String? = nil,
                    customerServicePhoneNumber: String? = nil,
                    daysRented: Int? = nil,
                    distance: Distance? = nil,
                    drivers: [Drivers]? = nil,
                    dropOff: DropOff,
                    insurances: [Insurances]? = nil,
                    noShowIndicator: Bool? = nil,
                    pickup: Pickup,
                    renterName: String? = nil,
                    total: Total,
                    vehicle: Vehicle? = nil
                ) {
                    self.affiliate = affiliate
                    self.bookingNumber = bookingNumber
                    self.carrierName = carrierName
                    self.customerServicePhoneNumber = customerServicePhoneNumber
                    self.daysRented = daysRented
                    self.distance = distance
                    self.drivers = drivers
                    self.dropOff = dropOff
                    self.insurances = insurances
                    self.noShowIndicator = noShowIndicator
                    self.pickup = pickup
                    self.renterName = renterName
                    self.total = total
                    self.vehicle = vehicle
                }

                /// Affiliate (such as travel agency) details for the rental.
                public struct Affiliate: Codable, Hashable, Sendable {
                    /// Affiliate partner code.
                    public var code: String?
                    /// Name of affiliate partner.
                    public var name: String?

                    public init(
                        code: String? = nil,
                        name: String? = nil
                    ) {
                        self.code = code
                        self.name = name
                    }
                }

                /// Distance details for the rental.
                public struct Distance: Codable, Hashable, Sendable {
                    /// Distance traveled.
                    public var amount: Int
                    /// Unit of measurement for the distance traveled.
                    public var unit: Unit

                    public init(
                        amount: Int,
                        unit: Unit
                    ) {
                        self.amount = amount
                        self.unit = unit
                    }

                    public enum Unit: String, Codable, Hashable, Sendable {
                        case kilometers
                        case miles
                    }
                }

                public struct Drivers: Codable, Hashable, Sendable {
                    /// Driver's date of birth.
                    public var dateOfBirth: DateOfBirth?
                    /// Driver's identification number.
                    public var driverIdentificationNumber: String?
                    /// Driver's tax number.
                    public var driverTaxNumber: String?
                    /// Driver's full name.
                    public var name: String

                    public init(
                        dateOfBirth: DateOfBirth? = nil,
                        driverIdentificationNumber: String? = nil,
                        driverTaxNumber: String? = nil,
                        name: String
                    ) {
                        self.dateOfBirth = dateOfBirth
                        self.driverIdentificationNumber = driverIdentificationNumber
                        self.driverTaxNumber = driverTaxNumber
                        self.name = name
                    }

                    /// Driver's date of birth.
                    public struct DateOfBirth: Codable, Hashable, Sendable {
                        /// Day of birth (1-31).
                        public var day: Int
                        /// Month of birth (1-12).
                        public var month: Int
                        /// Year of birth (must be greater than 1900).
                        public var year: Int

                        public init(
                            day: Int,
                            month: Int,
                            year: Int
                        ) {
                            self.day = day
                            self.month = month
                            self.year = year
                        }
                    }
                }

                /// Drop-off location details.
                public struct DropOff: Codable, Hashable, Sendable {
                    /// Address of the rental location.
                    public var address: Address
                    /// Location name.
                    public var locationName: String?
                    /// Timestamp for the location.
                    public var time: Date

                    public init(
                        address: Address,
                        locationName: String? = nil,
                        time: Date
                    ) {
                        self.address = address
                        self.locationName = locationName
                        self.time = time
                    }

                    /// Address of the rental location.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                public struct Insurances: Codable, Hashable, Sendable {
                    /// Amount of the insurance coverage in cents.
                    public var amount: Int
                    /// Currency of the insurance amount.
                    public var currency: Stripe.Currency?
                    /// Name of the insurance company.
                    public var insuranceCompanyName: String?
                    /// Type of insurance coverage.
                    public var insuranceType: InsuranceType

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        insuranceCompanyName: String? = nil,
                        insuranceType: InsuranceType
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.insuranceCompanyName = insuranceCompanyName
                        self.insuranceType = insuranceType
                    }

                    public enum InsuranceType: String, Codable, Hashable, Sendable {
                        case liabilitySupplement = "liability_supplement"
                        case lossDamageWaiver = "loss_damage_waiver"
                        case other
                        case partialDamageWaiver = "partial_damage_waiver"
                        case personalAccident = "personal_accident"
                        case personalEffects = "personal_effects"
                    }
                }

                /// Pickup location details.
                public struct Pickup: Codable, Hashable, Sendable {
                    /// Address of the rental location.
                    public var address: Address
                    /// Location name.
                    public var locationName: String?
                    /// Timestamp for the location.
                    public var time: Date

                    public init(
                        address: Address,
                        locationName: String? = nil,
                        time: Date
                    ) {
                        self.address = address
                        self.locationName = locationName
                        self.time = time
                    }

                    /// Address of the rental location.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                /// Total cost breakdown for the rental.
                public struct Total: Codable, Hashable, Sendable {
                    /// Total amount in cents.
                    public var amount: Int
                    /// Currency of the amount.
                    public var currency: Stripe.Currency?
                    /// Discount details for the rental.
                    public var discounts: Discounts?
                    /// Additional charges for the rental.
                    public var extraCharges: [ExtraCharges]?
                    /// Rate per unit for the rental.
                    public var ratePerUnit: Int?
                    /// Unit of measurement for the rate.
                    public var rateUnit: RateUnit?
                    /// Tax breakdown for the rental.
                    public var tax: Tax?

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        discounts: Discounts? = nil,
                        extraCharges: [ExtraCharges]? = nil,
                        ratePerUnit: Int? = nil,
                        rateUnit: RateUnit? = nil,
                        tax: Tax? = nil
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.discounts = discounts
                        self.extraCharges = extraCharges
                        self.ratePerUnit = ratePerUnit
                        self.rateUnit = rateUnit
                        self.tax = tax
                    }

                    public enum RateUnit: String, Codable, Hashable, Sendable {
                        case days
                        case kilometers
                        case miles
                        case months
                        case weeks
                    }

                    /// Discount details for the rental.
                    public struct Discounts: Codable, Hashable, Sendable {
                        /// Corporate client discount code.
                        public var corporateClientCode: String?
                        /// Coupon code applied to the rental.
                        public var coupon: String?
                        /// Maximum number of free miles or kilometers included.
                        public var maximumFreeMilesOrKilometers: Int?

                        public init(
                            corporateClientCode: String? = nil,
                            coupon: String? = nil,
                            maximumFreeMilesOrKilometers: Int? = nil
                        ) {
                            self.corporateClientCode = corporateClientCode
                            self.coupon = coupon
                            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
                        }
                    }

                    public struct ExtraCharges: Codable, Hashable, Sendable {
                        /// Amount of the extra charge in cents.
                        public var amount: Int
                        /// Type of extra charge.
                        public var `type`: Type

                        public init(
                            amount: Int,
                            `type`: Type
                        ) {
                            self.amount = amount
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case extraMileage = "extra_mileage"
                            case gas
                            case gps
                            case lateCharge = "late_charge"
                            case oneWayDropOff = "one_way_drop_off"
                            case other
                            case parking
                            case phone
                            case regularMileage = "regular_mileage"
                            case towing
                        }
                    }

                    /// Tax breakdown for the rental.
                    public struct Tax: Codable, Hashable, Sendable {
                        /// Indicates if the transaction is tax exempt.
                        public var taxExemptIndicator: Bool?
                        /// Array of tax details.
                        public var taxItems: [TaxItems]?

                        public init(
                            taxExemptIndicator: Bool? = nil,
                            taxItems: [TaxItems]? = nil
                        ) {
                            self.taxExemptIndicator = taxExemptIndicator
                            self.taxItems = taxItems
                        }

                        public struct TaxItems: Codable, Hashable, Sendable {
                            /// Tax amount.
                            public var amount: Int?
                            /// Tax rate applied.
                            public var rate: Int?
                            /// Type of tax applied.
                            public var `type`: String?

                            public init(
                                amount: Int? = nil,
                                rate: Int? = nil,
                                `type`: String? = nil
                            ) {
                                self.amount = amount
                                self.rate = rate
                                self.`type` = `type`
                            }
                        }
                    }
                }

                /// Vehicle details for the rental.
                public struct Vehicle: Codable, Hashable, Sendable {
                    /// Make of the rental vehicle.
                    public var make: String?
                    /// Model of the rental vehicle.
                    public var model: String?
                    /// Odometer reading at the time of rental.
                    public var odometer: Int?
                    /// Type of the rental vehicle.
                    public var `type`: Type?
                    /// Class of the rental vehicle.
                    public var vehicleClass: VehicleClass?
                    /// Vehicle identification number (VIN).
                    public var vehicleIdentificationNumber: String?

                    public init(
                        make: String? = nil,
                        model: String? = nil,
                        odometer: Int? = nil,
                        `type`: Type? = nil,
                        vehicleClass: VehicleClass? = nil,
                        vehicleIdentificationNumber: String? = nil
                    ) {
                        self.make = make
                        self.model = model
                        self.odometer = odometer
                        self.`type` = `type`
                        self.vehicleClass = vehicleClass
                        self.vehicleIdentificationNumber = vehicleIdentificationNumber
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case cargoVan = "cargo_van"
                        case compact
                        case economy
                        case exotic
                        case exoticSuv = "exotic_suv"
                        case fifteenPassengerVan = "fifteen_passenger_van"
                        case fourWheelDrive = "four_wheel_drive"
                        case fullSize = "full_size"
                        case intermediate
                        case largeSuv = "large_suv"
                        case largeTruck = "large_truck"
                        case luxury
                        case mediumSuv = "medium_suv"
                        case midsize
                        case mini
                        case minivan
                        case miscellaneous
                        case moped
                        case movingVan = "moving_van"
                        case premium
                        case regular
                        case smallMediumTruck = "small_medium_truck"
                        case smallSuv = "small_suv"
                        case special
                        case standard
                        case stretch
                        case subcompact
                        case taxi
                        case twelveFootTruck = "twelve_foot_truck"
                        case twelvePassengerVan = "twelve_passenger_van"
                        case twentyFootTruck = "twenty_foot_truck"
                        case twentyFourFootTruck = "twenty_four_foot_truck"
                        case twentySixFootTruck = "twenty_six_foot_truck"
                        case unique
                    }

                    public enum VehicleClass: String, Codable, Hashable, Sendable {
                        case business
                        case economy
                        case firstClass = "first_class"
                        case premiumEconomy = "premium_economy"
                    }
                }
            }

            public struct LodgingData: Codable, Hashable, Sendable {
                /// Accommodation details for the lodging.
                public var accommodation: Accommodation?
                /// Affiliate details if applicable.
                public var affiliate: Affiliate?
                /// Booking confirmation number for the lodging.
                public var bookingNumber: String?
                /// Check-in date.
                public var checkinAt: Date
                /// Check-out date.
                public var checkoutAt: Date
                /// Customer service phone number for the lodging company.
                public var customerServicePhoneNumber: String?
                /// Whether the lodging is compliant with any hotel fire safety regulations.
                public var fireSafetyActComplianceIndicator: Bool?
                /// List of guests for the lodging.
                public var guests: [Guests]?
                /// Host details for the lodging.
                public var host: Host?
                /// List of insurances for the lodging.
                public var insurances: [Insurances]?
                /// Whether the renter is a no-show.
                public var noShowIndicator: Bool?
                /// Renter ID number for the lodging.
                public var renterIdNumber: String?
                /// Renter name for the lodging.
                public var renterName: String?
                /// Total details for the lodging.
                public var total: Total

                public init(
                    accommodation: Accommodation? = nil,
                    affiliate: Affiliate? = nil,
                    bookingNumber: String? = nil,
                    checkinAt: Date,
                    checkoutAt: Date,
                    customerServicePhoneNumber: String? = nil,
                    fireSafetyActComplianceIndicator: Bool? = nil,
                    guests: [Guests]? = nil,
                    host: Host? = nil,
                    insurances: [Insurances]? = nil,
                    noShowIndicator: Bool? = nil,
                    renterIdNumber: String? = nil,
                    renterName: String? = nil,
                    total: Total
                ) {
                    self.accommodation = accommodation
                    self.affiliate = affiliate
                    self.bookingNumber = bookingNumber
                    self.checkinAt = checkinAt
                    self.checkoutAt = checkoutAt
                    self.customerServicePhoneNumber = customerServicePhoneNumber
                    self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
                    self.guests = guests
                    self.host = host
                    self.insurances = insurances
                    self.noShowIndicator = noShowIndicator
                    self.renterIdNumber = renterIdNumber
                    self.renterName = renterName
                    self.total = total
                }

                /// Accommodation details for the lodging.
                public struct Accommodation: Codable, Hashable, Sendable {
                    /// Type of accommodation.
                    public var accommodationType: AccommodationType?
                    /// Bed type.
                    public var bedType: String?
                    /// Daily accommodation rate in cents.
                    public var dailyRateAmount: Int?
                    /// Number of nights.
                    public var nights: Int?
                    /// Number of rooms, cabanas, apartments, and so on.
                    public var numberOfRooms: Int?
                    /// Rate type.
                    public var rateType: String?
                    /// Whether smoking is allowed.
                    public var smokingIndicator: Bool?

                    public init(
                        accommodationType: AccommodationType? = nil,
                        bedType: String? = nil,
                        dailyRateAmount: Int? = nil,
                        nights: Int? = nil,
                        numberOfRooms: Int? = nil,
                        rateType: String? = nil,
                        smokingIndicator: Bool? = nil
                    ) {
                        self.accommodationType = accommodationType
                        self.bedType = bedType
                        self.dailyRateAmount = dailyRateAmount
                        self.nights = nights
                        self.numberOfRooms = numberOfRooms
                        self.rateType = rateType
                        self.smokingIndicator = smokingIndicator
                    }

                    public enum AccommodationType: String, Codable, Hashable, Sendable {
                        case apartment
                        case cabana
                        case house
                        case penthouse
                        case room
                        case standard
                        case suite
                        case villa
                    }
                }

                /// Affiliate details if applicable.
                public struct Affiliate: Codable, Hashable, Sendable {
                    /// Affiliate partner code.
                    public var code: String?
                    /// Affiliate partner name.
                    public var name: String?

                    public init(
                        code: String? = nil,
                        name: String? = nil
                    ) {
                        self.code = code
                        self.name = name
                    }
                }

                public struct Guests: Codable, Hashable, Sendable {
                    /// Guest's full name.
                    public var name: String

                    public init(
                        name: String
                    ) {
                        self.name = name
                    }
                }

                /// Host details for the lodging.
                public struct Host: Codable, Hashable, Sendable {
                    /// Address of the host.
                    public var address: Address?
                    /// Host's country of domicile.
                    public var countryOfDomicile: String?
                    /// Reference number for the host.
                    public var hostReference: String?
                    /// Type of host.
                    public var hostType: HostType?
                    /// Name of the lodging property or host.
                    public var name: String?
                    /// Total number of reservations for the host.
                    public var numberOfReservations: Int?
                    /// Property phone number.
                    public var propertyPhoneNumber: String?
                    /// Host's registration date.
                    public var registeredAt: Date?

                    public init(
                        address: Address? = nil,
                        countryOfDomicile: String? = nil,
                        hostReference: String? = nil,
                        hostType: HostType? = nil,
                        name: String? = nil,
                        numberOfReservations: Int? = nil,
                        propertyPhoneNumber: String? = nil,
                        registeredAt: Date? = nil
                    ) {
                        self.address = address
                        self.countryOfDomicile = countryOfDomicile
                        self.hostReference = hostReference
                        self.hostType = hostType
                        self.name = name
                        self.numberOfReservations = numberOfReservations
                        self.propertyPhoneNumber = propertyPhoneNumber
                        self.registeredAt = registeredAt
                    }

                    public enum HostType: String, Codable, Hashable, Sendable {
                        case hostel
                        case hotel
                        case owner
                        case rentalAgency = "rental_agency"
                    }

                    /// Address of the host.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                public struct Insurances: Codable, Hashable, Sendable {
                    /// Price of the insurance coverage in cents.
                    public var amount: Int
                    /// Currency of the insurance amount.
                    public var currency: Stripe.Currency?
                    /// Name of the insurance company.
                    public var insuranceCompanyName: String?
                    /// Type of insurance coverage.
                    public var insuranceType: InsuranceType

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        insuranceCompanyName: String? = nil,
                        insuranceType: InsuranceType
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.insuranceCompanyName = insuranceCompanyName
                        self.insuranceType = insuranceType
                    }

                    public enum InsuranceType: String, Codable, Hashable, Sendable {
                        case bankruptcy
                        case cancelation
                        case emergency
                        case medical
                    }
                }

                /// Total details for the lodging.
                public struct Total: Codable, Hashable, Sendable {
                    /// Total price of the lodging reservation in cents.
                    public var amount: Int
                    /// Cash advances in cents.
                    public var cashAdvances: Int?
                    /// Currency of the total amount.
                    public var currency: Stripe.Currency?
                    /// Discount details for the lodging.
                    public var discounts: Discounts?
                    /// Additional charges for the lodging.
                    public var extraCharges: [ExtraCharges]?
                    /// Prepaid amount in cents.
                    public var prepaidAmount: Int?
                    /// Tax breakdown for the lodging reservation.
                    public var tax: Tax?

                    public init(
                        amount: Int,
                        cashAdvances: Int? = nil,
                        currency: Stripe.Currency? = nil,
                        discounts: Discounts? = nil,
                        extraCharges: [ExtraCharges]? = nil,
                        prepaidAmount: Int? = nil,
                        tax: Tax? = nil
                    ) {
                        self.amount = amount
                        self.cashAdvances = cashAdvances
                        self.currency = currency
                        self.discounts = discounts
                        self.extraCharges = extraCharges
                        self.prepaidAmount = prepaidAmount
                        self.tax = tax
                    }

                    /// Discount details for the lodging.
                    public struct Discounts: Codable, Hashable, Sendable {
                        /// Corporate client discount code.
                        public var corporateClientCode: String?
                        /// Coupon code.
                        public var coupon: String?

                        public init(
                            corporateClientCode: String? = nil,
                            coupon: String? = nil
                        ) {
                            self.corporateClientCode = corporateClientCode
                            self.coupon = coupon
                        }
                    }

                    public struct ExtraCharges: Codable, Hashable, Sendable {
                        /// Amount of the extra charge in cents.
                        public var amount: Int?
                        /// Type of extra charge.
                        public var `type`: Type?

                        public init(
                            amount: Int? = nil,
                            `type`: Type? = nil
                        ) {
                            self.amount = amount
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case giftShop = "gift_shop"
                            case laundry
                            case miniBar = "mini_bar"
                            case other
                            case phone
                            case restaurant
                        }
                    }

                    /// Tax breakdown for the lodging reservation.
                    public struct Tax: Codable, Hashable, Sendable {
                        /// Indicates whether the transaction is tax exempt.
                        public var taxExemptIndicator: Bool?
                        /// Tax details.
                        public var taxItems: [TaxItems]?

                        public init(
                            taxExemptIndicator: Bool? = nil,
                            taxItems: [TaxItems]? = nil
                        ) {
                            self.taxExemptIndicator = taxExemptIndicator
                            self.taxItems = taxItems
                        }

                        public struct TaxItems: Codable, Hashable, Sendable {
                            /// Tax amount in cents.
                            public var amount: Int?
                            /// Tax rate.
                            public var rate: Int?
                            /// Type of tax applied.
                            public var `type`: String?

                            public init(
                                amount: Int? = nil,
                                rate: Int? = nil,
                                `type`: String? = nil
                            ) {
                                self.amount = amount
                                self.rate = rate
                                self.`type` = `type`
                            }
                        }
                    }
                }
            }
        }

        /// If provided, this hash will be used to create a PaymentMethod.
        public struct PaymentMethodData: Codable, Hashable, Sendable {
            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public var acssDebit: AcssDebit?
            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public var affirm: Affirm?
            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public var afterpayClearpay: AfterpayClearpay?
            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public var alipay: Alipay?
            /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
            public var allowRedisplay: AllowRedisplay?
            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public var alma: Alma?
            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public var amazonPay: AmazonPay?
            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public var auBecsDebit: AuBecsDebit?
            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public var bacsDebit: BacsDebit?
            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public var bancontact: Bancontact?
            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public var billie: Billie?
            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public var billingDetails: BillingDetails?
            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public var boleto: Boleto?
            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public var cashapp: Cashapp?
            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public var crypto: Crypto?
            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public var customerBalance: CustomerBalance?
            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public var eps: Eps?
            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public var fpx: Fpx?
            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public var giropay: Giropay?
            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public var grabpay: Grabpay?
            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public var ideal: Ideal?
            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public var interacPresent: InteracPresent?
            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public var kakaoPay: KakaoPay?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public var klarna: Klarna?
            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public var konbini: Konbini?
            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public var krCard: KrCard?
            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public var link: Link?
            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public var mbWay: MbWay?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public var mobilepay: Mobilepay?
            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public var multibanco: Multibanco?
            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public var naverPay: NaverPay?
            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public var nzBankAccount: NzBankAccount?
            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public var oxxo: Oxxo?
            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public var p24: P24?
            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public var payByBank: PayByBank?
            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public var payco: Payco?
            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public var paynow: Paynow?
            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public var paypal: Paypal?
            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public var paypay: Paypay?
            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public var payto: Payto?
            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public var pix: Pix?
            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public var promptpay: Promptpay?
            /// Options to configure Radar.
            public var radarOptions: RadarOptions?
            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public var revolutPay: RevolutPay?
            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public var samsungPay: SamsungPay?
            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public var satispay: Satispay?
            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public var scalapay: Scalapay?
            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public var sepaDebit: SepaDebit?
            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public var sequra: Sequra?
            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public var sofort: Sofort?
            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public var sunbit: Sunbit?
            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public var swish: Swish?
            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public var twint: Twint?
            /// The type of the PaymentMethod.
            public var `type`: Type
            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public var upi: Upi?
            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?
            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public var wechatPay: WechatPay?
            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public var zip: Zip?

            public init(
                acssDebit: AcssDebit? = nil,
                affirm: Affirm? = nil,
                afterpayClearpay: AfterpayClearpay? = nil,
                alipay: Alipay? = nil,
                allowRedisplay: AllowRedisplay? = nil,
                alma: Alma? = nil,
                amazonPay: AmazonPay? = nil,
                auBecsDebit: AuBecsDebit? = nil,
                bacsDebit: BacsDebit? = nil,
                bancontact: Bancontact? = nil,
                billie: Billie? = nil,
                billingDetails: BillingDetails? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                boleto: Boleto? = nil,
                cashapp: Cashapp? = nil,
                crypto: Crypto? = nil,
                customerBalance: CustomerBalance? = nil,
                eps: Eps? = nil,
                fpx: Fpx? = nil,
                giropay: Giropay? = nil,
                grabpay: Grabpay? = nil,
                ideal: Ideal? = nil,
                interacPresent: InteracPresent? = nil,
                kakaoPay: KakaoPay? = nil,
                klarna: Klarna? = nil,
                konbini: Konbini? = nil,
                krCard: KrCard? = nil,
                link: Link? = nil,
                mbWay: MbWay? = nil,
                metadata: [String: String]? = nil,
                mobilepay: Mobilepay? = nil,
                multibanco: Multibanco? = nil,
                naverPay: NaverPay? = nil,
                nzBankAccount: NzBankAccount? = nil,
                oxxo: Oxxo? = nil,
                p24: P24? = nil,
                payByBank: PayByBank? = nil,
                payco: Payco? = nil,
                paynow: Paynow? = nil,
                paypal: Paypal? = nil,
                paypay: Paypay? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                promptpay: Promptpay? = nil,
                radarOptions: RadarOptions? = nil,
                revolutPay: RevolutPay? = nil,
                samsungPay: SamsungPay? = nil,
                satispay: Satispay? = nil,
                scalapay: Scalapay? = nil,
                sepaDebit: SepaDebit? = nil,
                sequra: Sequra? = nil,
                sofort: Sofort? = nil,
                sunbit: Sunbit? = nil,
                swish: Swish? = nil,
                twint: Twint? = nil,
                `type`: Type,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil,
                wechatPay: WechatPay? = nil,
                zip: Zip? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.allowRedisplay = allowRedisplay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.billingDetails = billingDetails
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.metadata = metadata
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.radarOptions = radarOptions
                self.revolutPay = revolutPay
                self.samsungPay = samsungPay
                self.satispay = satispay
                self.scalapay = scalapay
                self.sepaDebit = sepaDebit
                self.sequra = sequra
                self.sofort = sofort
                self.sunbit = sunbit
                self.swish = swish
                self.twint = twint
                self.`type` = `type`
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case acssDebit = "acss_debit"
                case affirm
                case afterpayClearpay = "afterpay_clearpay"
                case alipay
                case alma
                case amazonPay = "amazon_pay"
                case auBecsDebit = "au_becs_debit"
                case bacsDebit = "bacs_debit"
                case bancontact
                case billie
                case bizum
                case blik
                case boleto
                case cashapp
                case crypto
                case customerBalance = "customer_balance"
                case eps
                case fpx
                case giropay
                case grabpay
                case ideal
                case kakaoPay = "kakao_pay"
                case klarna
                case konbini
                case krCard = "kr_card"
                case link
                case mbWay = "mb_way"
                case mobilepay
                case multibanco
                case naverPay = "naver_pay"
                case nzBankAccount = "nz_bank_account"
                case oxxo
                case p24
                case payByBank = "pay_by_bank"
                case payco
                case paynow
                case paypal
                case paypay
                case payto
                case pix
                case promptpay
                case revolutPay = "revolut_pay"
                case samsungPay = "samsung_pay"
                case satispay
                case scalapay
                case sepaDebit = "sepa_debit"
                case sequra
                case sofort
                case sunbit
                case swish
                case twint
                case upi
                case usBankAccount = "us_bank_account"
                case wechatPay = "wechat_pay"
                case zip
            }

            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Customer's bank account number.
                public var accountNumber: String
                /// Institution number of the customer's bank.
                public var institutionNumber: String
                /// Transit number of the customer's bank.
                public var transitNumber: String

                public init(
                    accountNumber: String,
                    institutionNumber: String,
                    transitNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.institutionNumber = institutionNumber
                    self.transitNumber = transitNumber
                }
            }

            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public struct Affirm: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public struct Alipay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public struct Alma: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String

                public init(
                    accountNumber: String,
                    bsbNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                }
            }

            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Account number of the bank account that the funds will be debited from.
                public var accountNumber: String?
                /// Sort code of the bank account.
                public var sortCode: String?

                public init(
                    accountNumber: String? = nil,
                    sortCode: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.sortCode = sortCode
                }
            }

            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public struct Bancontact: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public struct Billie: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public struct BillingDetails: Codable, Hashable, Sendable {
                /// Billing address.
                public var address: Stripe.Clearable<Address>?
                /// Email address.
                public var email: String?
                /// Full name.
                public var name: String?
                /// Billing phone number (including extension).
                public var phone: String?
                /// Taxpayer identification number.
                public var taxId: String?

                public init(
                    address: Stripe.Clearable<Address>? = nil,
                    email: String? = nil,
                    name: String? = nil,
                    phone: String? = nil,
                    taxId: String? = nil
                ) {
                    self.address = address
                    self.email = email
                    self.name = name
                    self.phone = phone
                    self.taxId = taxId
                }

                public struct Address: Codable, Hashable, Sendable {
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

            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public struct Boleto: Codable, Hashable, Sendable {
                /// The tax ID of the customer (CPF for individual consumers or CNPJ for businesses consumers).
                public var taxId: String

                public init(
                    taxId: String
                ) {
                    self.taxId = taxId
                }
            }

            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public struct Cashapp: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public struct Crypto: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public struct CustomerBalance: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public struct Eps: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case arzteUndApothekerBank = "arzte_und_apotheker_bank"
                    case austrianAnadiBankAg = "austrian_anadi_bank_ag"
                    case bankAustria = "bank_austria"
                    case bankhausCarlSpangler = "bankhaus_carl_spangler"
                    case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
                    case bawagPskAg = "bawag_psk_ag"
                    case bksBankAg = "bks_bank_ag"
                    case brullKallmusBankAg = "brull_kallmus_bank_ag"
                    case btvVierLanderBank = "btv_vier_lander_bank"
                    case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
                    case deutscheBankAg = "deutsche_bank_ag"
                    case dolomitenbank
                    case easybankAg = "easybank_ag"
                    case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
                    case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
                    case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
                    case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
                    case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
                    case hypoTirolBankAg = "hypo_tirol_bank_ag"
                    case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
                    case marchfelderBank = "marchfelder_bank"
                    case oberbankAg = "oberbank_ag"
                    case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
                    case schoellerbankAg = "schoellerbank_ag"
                    case spardaBankWien = "sparda_bank_wien"
                    case volksbankGruppe = "volksbank_gruppe"
                    case volkskreditbankAg = "volkskreditbank_ag"
                    case vrBankBraunau = "vr_bank_braunau"
                }
            }

            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public struct Fpx: Codable, Hashable, Sendable {
                /// Account holder type for FPX transaction.
                public var accountHolderType: AccountHolderType?
                /// The customer's bank.
                public var bank: Bank

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    bank: Bank
                ) {
                    self.accountHolderType = accountHolderType
                    self.bank = bank
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case affinBank = "affin_bank"
                    case agrobank
                    case allianceBank = "alliance_bank"
                    case ambank
                    case bankIslam = "bank_islam"
                    case bankMuamalat = "bank_muamalat"
                    case bankOfChina = "bank_of_china"
                    case bankRakyat = "bank_rakyat"
                    case bnpParibas = "bnp_paribas"
                    case bsn
                    case cimb
                    case citibank
                    case deutscheBank = "deutsche_bank"
                    case hongLeongBank = "hong_leong_bank"
                    case hsbc
                    case kfh
                    case maybank2e
                    case maybank2u
                    case mbsbBank = "mbsb_bank"
                    case ocbc
                    case pbEnterprise = "pb_enterprise"
                    case publicBank = "public_bank"
                    case rhb
                    case standardChartered = "standard_chartered"
                    case uob
                }
            }

            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public struct Giropay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public struct Grabpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public struct Ideal: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case abnAmro = "abn_amro"
                    case adyen
                    case asnBank = "asn_bank"
                    case bunq
                    case buut
                    case finom
                    case handelsbanken
                    case ing
                    case knab
                    case mollie
                    case moneyou
                    case n26
                    case nn
                    case rabobank
                    case regiobank
                    case revolut
                    case snsBank = "sns_bank"
                    case triodosBank = "triodos_bank"
                    case vanLanschot = "van_lanschot"
                    case yoursafe
                }
            }

            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public struct KakaoPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public struct Klarna: Codable, Hashable, Sendable {
                /// Customer's date of birth.
                public var dob: Dob?

                public init(
                    dob: Dob? = nil
                ) {
                    self.dob = dob
                }

                /// Customer's date of birth.
                public struct Dob: Codable, Hashable, Sendable {
                    /// The day of birth, between 1 and 31.
                    public var day: Int
                    /// The month of birth, between 1 and 12.
                    public var month: Int
                    /// The four-digit year of birth.
                    public var year: Int

                    public init(
                        day: Int,
                        month: Int,
                        year: Int
                    ) {
                        self.day = day
                        self.month = month
                        self.year = year
                    }
                }
            }

            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public struct Konbini: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public struct KrCard: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public struct Link: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public struct MbWay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public struct Mobilepay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public struct Multibanco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public struct NaverPay: Codable, Hashable, Sendable {
                /// Whether to use Naver Pay points or a card to fund this transaction.
                public var funding: Funding?

                public init(
                    funding: Funding? = nil
                ) {
                    self.funding = funding
                }

                public enum Funding: String, Codable, Hashable, Sendable {
                    case card
                    case points
                }
            }

            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// The name on the bank account.
                public var accountHolderName: String?
                /// The account number for the bank account.
                public var accountNumber: String
                /// The numeric code for the bank account's bank.
                public var bankCode: String
                /// The numeric code for the bank account's bank branch.
                public var branchCode: String
                public var reference: String?
                /// The suffix of the bank account number.
                public var suffix: String

                public init(
                    accountHolderName: String? = nil,
                    accountNumber: String,
                    bankCode: String,
                    branchCode: String,
                    reference: String? = nil,
                    suffix: String
                ) {
                    self.accountHolderName = accountHolderName
                    self.accountNumber = accountNumber
                    self.bankCode = bankCode
                    self.branchCode = branchCode
                    self.reference = reference
                    self.suffix = suffix
                }
            }

            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public struct Oxxo: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public struct P24: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case aliorBank = "alior_bank"
                    case bankMillennium = "bank_millennium"
                    case bankNowyBfgSa = "bank_nowy_bfg_sa"
                    case bankPekaoSa = "bank_pekao_sa"
                    case bankiSpbdzielcze = "banki_spbdzielcze"
                    case blik
                    case bnpParibas = "bnp_paribas"
                    case boz
                    case citiHandlowy = "citi_handlowy"
                    case creditAgricole = "credit_agricole"
                    case envelobank
                    case etransferPocztowy24 = "etransfer_pocztowy24"
                    case getinBank = "getin_bank"
                    case ideabank
                    case ing
                    case inteligo
                    case mbankMtransfer = "mbank_mtransfer"
                    case nestPrzelew = "nest_przelew"
                    case noblePay = "noble_pay"
                    case pbacZIpko = "pbac_z_ipko"
                    case plusBank = "plus_bank"
                    case santanderPrzelew24 = "santander_przelew24"
                    case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
                    case toyotaBank = "toyota_bank"
                    case velobank
                    case volkswagenBank = "volkswagen_bank"
                }
            }

            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public struct Payco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public struct Paynow: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public struct Paypal: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public struct Payto: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String?
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String?
                /// The PayID alias for the bank account.
                public var payId: String?

                public init(
                    accountNumber: String? = nil,
                    bsbNumber: String? = nil,
                    payId: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                    self.payId = payId
                }
            }

            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public struct Pix: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public struct Promptpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Options to configure Radar.
            public struct RadarOptions: Codable, Hashable, Sendable {
                /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
                public var session: String?

                public init(
                    session: String? = nil
                ) {
                    self.session = session
                }
            }

            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public struct RevolutPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public struct SamsungPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public struct Satispay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public struct Scalapay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// IBAN of the bank account.
                public var iban: String

                public init(
                    iban: String
                ) {
                    self.iban = iban
                }
            }

            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public struct Sequra: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public struct Sofort: Codable, Hashable, Sendable {
                /// Two-letter ISO code representing the country the bank account is located in.
                public var country: Country

                public init(
                    country: Country
                ) {
                    self.country = country
                }

                public enum Country: String, Codable, Hashable, Sendable {
                    case AT
                    case BE
                    case DE
                    case ES
                    case IT
                    case NL
                }
            }

            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public struct Sunbit: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public struct Swish: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public struct Twint: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
                }

                /// Configuration options for setting up an eMandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments.
                    public var amount: Int?
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType?
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?

                    public init(
                        amount: Int? = nil,
                        amountType: AmountType? = nil,
                        description: String? = nil,
                        endDate: Date? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }
                }
            }

            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Account holder type: individual or company.
                public var accountHolderType: AccountHolderType?
                /// Account number of the bank account.
                public var accountNumber: String?
                /// Account type: checkings or savings.
                public var accountType: AccountType?
                /// The ID of a Financial Connections Account to use as a payment method.
                public var financialConnectionsAccount: String?
                /// Routing number of the bank account.
                public var routingNumber: String?

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    accountNumber: String? = nil,
                    accountType: AccountType? = nil,
                    financialConnectionsAccount: String? = nil,
                    routingNumber: String? = nil
                ) {
                    self.accountHolderType = accountHolderType
                    self.accountNumber = accountNumber
                    self.accountType = accountType
                    self.financialConnectionsAccount = financialConnectionsAccount
                    self.routingNumber = routingNumber
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum AccountType: String, Codable, Hashable, Sendable {
                    case checking
                    case savings
                }
            }

            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public struct WechatPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public struct Zip: Codable, Hashable, Sendable {
                public init() {}
            }
        }

        /// Payment method-specific configuration for this PaymentIntent.
        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// If this is a `acss_debit` PaymentMethod, this sub-hash contains details about the ACSS Debit payment method options.
            public var acssDebit: Stripe.Clearable<AcssDebit>?
            /// If this is an `affirm` PaymentMethod, this sub-hash contains details about the Affirm payment method options.
            public var affirm: Stripe.Clearable<Affirm>?
            /// If this is a `afterpay_clearpay` PaymentMethod, this sub-hash contains details about the Afterpay Clearpay payment.
            public var afterpayClearpay: Stripe.Clearable<AfterpayClearpay>?
            /// If this is a `alipay` PaymentMethod, this sub-hash contains details about the Alipay payment method options.
            public var alipay: Stripe.Clearable<Alipay>?
            /// If this is a `alma` PaymentMethod, this sub-hash contains details about the Alma payment method options.
            public var alma: Stripe.Clearable<Alma>?
            /// If this is a `amazon_pay` PaymentMethod, this sub-hash contains details about the Amazon Pay payment method options.
            public var amazonPay: Stripe.Clearable<AmazonPay>?
            /// If this is a `au_becs_debit` PaymentMethod, this sub-hash contains details about the AU BECS Direct Debit payment.
            public var auBecsDebit: Stripe.Clearable<AuBecsDebit>?
            /// If this is a `bacs_debit` PaymentMethod, this sub-hash contains details about the BACS Debit payment method options.
            public var bacsDebit: Stripe.Clearable<BacsDebit>?
            /// If this is a `bancontact` PaymentMethod, this sub-hash contains details about the Bancontact payment method options.
            public var bancontact: Stripe.Clearable<Bancontact>?
            /// If this is a `billie` PaymentMethod, this sub-hash contains details about the Billie payment method options.
            public var billie: Stripe.Clearable<Billie>?
            /// If this is a `bizum` PaymentMethod, this sub-hash contains details about the Bizum payment method options.
            public var bizum: Stripe.Clearable<Bizum>?
            /// If this is a `blik` PaymentMethod, this sub-hash contains details about the BLIK payment method options.
            public var blik: Stripe.Clearable<Blik>?
            /// If this is a `boleto` PaymentMethod, this sub-hash contains details about the Boleto payment method options.
            public var boleto: Stripe.Clearable<Boleto>?
            /// Configuration for any card payments attempted on this PaymentIntent.
            public var card: Stripe.Clearable<Card>?
            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the Card Present payment method.
            public var cardPresent: Stripe.Clearable<CardPresent>?
            /// If this is a `cashapp` PaymentMethod, this sub-hash contains details about the Cash App Pay payment method options.
            public var cashapp: Stripe.Clearable<Cashapp>?
            /// If this is a `crypto` PaymentMethod, this sub-hash contains details about the Crypto payment method options.
            public var crypto: Stripe.Clearable<Crypto>?
            /// If this is a `customer balance` PaymentMethod, this sub-hash contains details about the customer balance payment.
            public var customerBalance: Stripe.Clearable<CustomerBalance>?
            /// If this is a `eps` PaymentMethod, this sub-hash contains details about the EPS payment method options.
            public var eps: Stripe.Clearable<Eps>?
            /// If this is a `fpx` PaymentMethod, this sub-hash contains details about the FPX payment method options.
            public var fpx: Stripe.Clearable<Fpx>?
            /// If this is a `giropay` PaymentMethod, this sub-hash contains details about the Giropay payment method options.
            public var giropay: Stripe.Clearable<Giropay>?
            /// If this is a `grabpay` PaymentMethod, this sub-hash contains details about the Grabpay payment method options.
            public var grabpay: Stripe.Clearable<Grabpay>?
            /// If this is a `ideal` PaymentMethod, this sub-hash contains details about the Ideal payment method options.
            public var ideal: Stripe.Clearable<Ideal>?
            /// If this is a `interac_present` PaymentMethod, this sub-hash contains details about the Card Present payment method.
            public var interacPresent: Stripe.Clearable<InteracPresent>?
            /// If this is a `kakao_pay` PaymentMethod, this sub-hash contains details about the Kakao Pay payment method options.
            public var kakaoPay: Stripe.Clearable<KakaoPay>?
            /// If this is a `klarna` PaymentMethod, this sub-hash contains details about the Klarna payment method options.
            public var klarna: Stripe.Clearable<Klarna>?
            /// If this is a `konbini` PaymentMethod, this sub-hash contains details about the Konbini payment method options.
            public var konbini: Stripe.Clearable<Konbini>?
            /// If this is a `kr_card` PaymentMethod, this sub-hash contains details about the KR Card payment method options.
            public var krCard: Stripe.Clearable<KrCard>?
            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public var link: Stripe.Clearable<Link>?
            /// If this is a `mb_way` PaymentMethod, this sub-hash contains details about the MB WAY payment method options.
            public var mbWay: Stripe.Clearable<MbWay>?
            /// If this is a `MobilePay` PaymentMethod, this sub-hash contains details about the MobilePay payment method options.
            public var mobilepay: Stripe.Clearable<Mobilepay>?
            /// If this is a `multibanco` PaymentMethod, this sub-hash contains details about the Multibanco payment method options.
            public var multibanco: Stripe.Clearable<Multibanco>?
            /// If this is a `naver_pay` PaymentMethod, this sub-hash contains details about the Naver Pay payment method options.
            public var naverPay: Stripe.Clearable<NaverPay>?
            /// If this is a `nz_bank_account` PaymentMethod, this sub-hash contains details about the NZ BECS Direct Debit payment.
            public var nzBankAccount: Stripe.Clearable<NzBankAccount>?
            /// If this is a `oxxo` PaymentMethod, this sub-hash contains details about the OXXO payment method options.
            public var oxxo: Stripe.Clearable<Oxxo>?
            /// If this is a `p24` PaymentMethod, this sub-hash contains details about the Przelewy24 payment method options.
            public var p24: Stripe.Clearable<P24>?
            /// If this is a `pay_by_bank` PaymentMethod, this sub-hash contains details about the PayByBank payment method options.
            public var payByBank: Stripe.Clearable<PayByBank>?
            /// If this is a `payco` PaymentMethod, this sub-hash contains details about the PAYCO payment method options.
            public var payco: Stripe.Clearable<Payco>?
            /// If this is a `paynow` PaymentMethod, this sub-hash contains details about the PayNow payment method options.
            public var paynow: Stripe.Clearable<Paynow>?
            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public var paypal: Stripe.Clearable<Paypal>?
            /// If this is a `paypay` PaymentMethod, this sub-hash contains details about the PayPay payment method options.
            public var paypay: Stripe.Clearable<Paypay>?
            /// If this is a `payto` PaymentMethod, this sub-hash contains details about the PayTo payment method options.
            public var payto: Stripe.Clearable<Payto>?
            /// If this is a `pix` PaymentMethod, this sub-hash contains details about the Pix payment method options.
            public var pix: Stripe.Clearable<Pix>?
            /// If this is a `promptpay` PaymentMethod, this sub-hash contains details about the PromptPay payment method options.
            public var promptpay: Stripe.Clearable<Promptpay>?
            /// If this is a `revolut_pay` PaymentMethod, this sub-hash contains details about the Revolut Pay payment method options.
            public var revolutPay: Stripe.Clearable<RevolutPay>?
            /// If this is a `samsung_pay` PaymentMethod, this sub-hash contains details about the Samsung Pay payment method options.
            public var samsungPay: Stripe.Clearable<SamsungPay>?
            /// If this is a `satispay` PaymentMethod, this sub-hash contains details about the Satispay payment method options.
            public var satispay: Stripe.Clearable<Satispay>?
            /// If this is a `scalapay` PaymentMethod, this sub-hash contains details about the ScalaPay payment method options.
            public var scalapay: Stripe.Clearable<Scalapay>?
            /// If this is a `sepa_debit` PaymentIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public var sepaDebit: Stripe.Clearable<SepaDebit>?
            /// If this is a `sequra` PaymentMethod, this sub-hash contains details about the SeQura payment method options.
            public var sequra: Stripe.Clearable<Sequra>?
            /// If this is a `sofort` PaymentMethod, this sub-hash contains details about the SOFORT payment method options.
            public var sofort: Stripe.Clearable<Sofort>?
            /// If this is a `sunbit` PaymentMethod, this sub-hash contains details about the Sunbit payment method options.
            public var sunbit: Stripe.Clearable<Sunbit>?
            /// If this is a `Swish` PaymentMethod, this sub-hash contains details about the Swish payment method options.
            public var swish: Stripe.Clearable<Swish>?
            /// If this is a `twint` PaymentMethod, this sub-hash contains details about the TWINT payment method options.
            public var twint: Stripe.Clearable<Twint>?
            /// If this is a `upi` PaymentIntent, this sub-hash contains details about the UPI payment method options.
            public var upi: Stripe.Clearable<Upi>?
            /// If this is a `us_bank_account` PaymentMethod, this sub-hash contains details about the US bank account payment method.
            public var usBankAccount: Stripe.Clearable<UsBankAccount>?
            /// If this is a `wechat_pay` PaymentMethod, this sub-hash contains details about the WeChat Pay payment method options.
            public var wechatPay: Stripe.Clearable<WechatPay>?
            /// If this is a `zip` PaymentMethod, this sub-hash contains details about the Zip payment method options.
            public var zip: Stripe.Clearable<Zip>?

            public init(
                acssDebit: Stripe.Clearable<AcssDebit>? = nil,
                affirm: Stripe.Clearable<Affirm>? = nil,
                afterpayClearpay: Stripe.Clearable<AfterpayClearpay>? = nil,
                alipay: Stripe.Clearable<Alipay>? = nil,
                alma: Stripe.Clearable<Alma>? = nil,
                amazonPay: Stripe.Clearable<AmazonPay>? = nil,
                auBecsDebit: Stripe.Clearable<AuBecsDebit>? = nil,
                bacsDebit: Stripe.Clearable<BacsDebit>? = nil,
                bancontact: Stripe.Clearable<Bancontact>? = nil,
                billie: Stripe.Clearable<Billie>? = nil,
                bizum: Stripe.Clearable<Bizum>? = nil,
                blik: Stripe.Clearable<Blik>? = nil,
                boleto: Stripe.Clearable<Boleto>? = nil,
                card: Stripe.Clearable<Card>? = nil,
                cardPresent: Stripe.Clearable<CardPresent>? = nil,
                cashapp: Stripe.Clearable<Cashapp>? = nil,
                crypto: Stripe.Clearable<Crypto>? = nil,
                customerBalance: Stripe.Clearable<CustomerBalance>? = nil,
                eps: Stripe.Clearable<Eps>? = nil,
                fpx: Stripe.Clearable<Fpx>? = nil,
                giropay: Stripe.Clearable<Giropay>? = nil,
                grabpay: Stripe.Clearable<Grabpay>? = nil,
                ideal: Stripe.Clearable<Ideal>? = nil,
                interacPresent: Stripe.Clearable<InteracPresent>? = nil,
                kakaoPay: Stripe.Clearable<KakaoPay>? = nil,
                klarna: Stripe.Clearable<Klarna>? = nil,
                konbini: Stripe.Clearable<Konbini>? = nil,
                krCard: Stripe.Clearable<KrCard>? = nil,
                link: Stripe.Clearable<Link>? = nil,
                mbWay: Stripe.Clearable<MbWay>? = nil,
                mobilepay: Stripe.Clearable<Mobilepay>? = nil,
                multibanco: Stripe.Clearable<Multibanco>? = nil,
                naverPay: Stripe.Clearable<NaverPay>? = nil,
                nzBankAccount: Stripe.Clearable<NzBankAccount>? = nil,
                oxxo: Stripe.Clearable<Oxxo>? = nil,
                p24: Stripe.Clearable<P24>? = nil,
                payByBank: Stripe.Clearable<PayByBank>? = nil,
                payco: Stripe.Clearable<Payco>? = nil,
                paynow: Stripe.Clearable<Paynow>? = nil,
                paypal: Stripe.Clearable<Paypal>? = nil,
                paypay: Stripe.Clearable<Paypay>? = nil,
                payto: Stripe.Clearable<Payto>? = nil,
                pix: Stripe.Clearable<Pix>? = nil,
                promptpay: Stripe.Clearable<Promptpay>? = nil,
                revolutPay: Stripe.Clearable<RevolutPay>? = nil,
                samsungPay: Stripe.Clearable<SamsungPay>? = nil,
                satispay: Stripe.Clearable<Satispay>? = nil,
                scalapay: Stripe.Clearable<Scalapay>? = nil,
                sepaDebit: Stripe.Clearable<SepaDebit>? = nil,
                sequra: Stripe.Clearable<Sequra>? = nil,
                sofort: Stripe.Clearable<Sofort>? = nil,
                sunbit: Stripe.Clearable<Sunbit>? = nil,
                swish: Stripe.Clearable<Swish>? = nil,
                twint: Stripe.Clearable<Twint>? = nil,
                upi: Stripe.Clearable<Upi>? = nil,
                usBankAccount: Stripe.Clearable<UsBankAccount>? = nil,
                wechatPay: Stripe.Clearable<WechatPay>? = nil,
                zip: Stripe.Clearable<Zip>? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.card = card
                self.cardPresent = cardPresent
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.revolutPay = revolutPay
                self.samsungPay = samsungPay
                self.satispay = satispay
                self.scalapay = scalapay
                self.sepaDebit = sepaDebit
                self.sequra = sequra
                self.sofort = sofort
                self.sunbit = sunbit
                self.swish = swish
                self.twint = twint
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                    self.verificationMethod = verificationMethod
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                    case microdeposits
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// A URL for custom mandate text to render during confirmation step.
                    public var customMandateUrl: String?
                    /// Description of the mandate interval.
                    public var intervalDescription: String?
                    /// Payment schedule for the mandate.
                    public var paymentSchedule: PaymentSchedule?
                    /// Transaction type of the mandate.
                    public var transactionType: TransactionType?

                    public init(
                        customMandateUrl: String? = nil,
                        intervalDescription: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        transactionType: TransactionType? = nil
                    ) {
                        self.customMandateUrl = customMandateUrl
                        self.intervalDescription = intervalDescription
                        self.paymentSchedule = paymentSchedule
                        self.transactionType = transactionType
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case combined
                        case interval
                        case sporadic
                    }

                    public enum TransactionType: String, Codable, Hashable, Sendable {
                        case business
                        case personal
                    }
                }
            }

            public struct Affirm: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Preferred language of the Affirm authorization page that the customer is redirected to.
                public var preferredLocale: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    preferredLocale: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.preferredLocale = preferredLocale
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// An internal identifier or reference that this payment corresponds to.
                public var reference: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    reference: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.reference = reference
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Alipay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Alma: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?

                public init(
                    captureMethod: CaptureMethod? = nil
                ) {
                    self.captureMethod = captureMethod
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct AmazonPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Prefix used to generate the Mandate reference.
                    public var referencePrefix: String?

                    public init(
                        referencePrefix: String? = nil
                    ) {
                        self.referencePrefix = referencePrefix
                    }
                }
            }

            public struct Bancontact: Codable, Hashable, Sendable {
                /// Preferred language of the Bancontact authorization page that the customer is redirected to.
                public var preferredLanguage: PreferredLanguage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    preferredLanguage: PreferredLanguage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.preferredLanguage = preferredLanguage
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum PreferredLanguage: String, Codable, Hashable, Sendable {
                    case de
                    case en
                    case fr
                    case nl
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Billie: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Registration details about the buyer's organization.
                public var companyDetails: Stripe.Clearable<CompanyDetails>?
                /// An identifier or reference that this payment corresponds to.
                public var reference: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    companyDetails: Stripe.Clearable<CompanyDetails>? = nil,
                    reference: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.companyDetails = companyDetails
                    self.reference = reference
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public struct CompanyDetails: Codable, Hashable, Sendable {
                    /// The address the company or entity is registered with.
                    public var registeredAddress: Stripe.Clearable<RegisteredAddress>?
                    /// Company or entity name.
                    public var registeredName: String?
                    /// The official registration number for the given registration type.
                    public var registrationNumber: String?
                    /// Type of registration the company or entity holds in their registered country.
                    public var registrationType: RegistrationType?
                    /// VAT id number.
                    public var vat: String?

                    public init(
                        registeredAddress: Stripe.Clearable<RegisteredAddress>? = nil,
                        registeredName: String? = nil,
                        registrationNumber: String? = nil,
                        registrationType: RegistrationType? = nil,
                        vat: String? = nil
                    ) {
                        self.registeredAddress = registeredAddress
                        self.registeredName = registeredName
                        self.registrationNumber = registrationNumber
                        self.registrationType = registrationType
                        self.vat = vat
                    }

                    public enum RegistrationType: String, Codable, Hashable, Sendable {
                        case value = ""
                        case chEin = "ch_ein"
                        case deHrb = "de_hrb"
                        case dkCvr = "dk_cvr"
                        case esCif = "es_cif"
                        case fiTunnus = "fi_tunnus"
                        case frSiren = "fr_siren"
                        case frSiret = "fr_siret"
                        case itRea = "it_rea"
                        case nlKvk = "nl_kvk"
                        case noOrgNumber = "no_org_number"
                        case noPno = "no_pno"
                        case seOrgNumber = "se_org_number"
                        case sePno = "se_pno"
                        case ukCrn = "uk_crn"
                    }

                    public struct RegisteredAddress: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String?
                        /// Two-letter country code.
                        public var country: String?
                        /// Address line 1 (e.g., street, PO Box, or company name).
                        public var line1: String?
                        /// Address line 2 (e.g., apartment, suite, unit, or building).
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String?
                        /// State, county, province, or region.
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

            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Blik: Codable, Hashable, Sendable {
                /// The 6-digit BLIK code that a customer has generated using their banking application.
                public var code: String?
                /// Details of the BLIK mandate.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    code: String? = nil,
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.code = code
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }

                /// Details of the BLIK mandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Expiry date of the mandate.
                    public var expiresAt: Date?

                    public init(
                        expiresAt: Date? = nil
                    ) {
                        self.expiresAt = expiresAt
                    }
                }
            }

            public struct Boleto: Codable, Hashable, Sendable {
                /// The number of calendar days before a Boleto voucher expires.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Card: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// A single-use `cvc_update` Token that represents a card CVC value.
                public var cvcToken: String?
                /// Installment configuration for payments attempted on this PaymentIntent.
                public var installments: Installments?
                /// Configuration options for setting up an eMandate for cards issued in India.
                public var mandateOptions: MandateOptions?
                /// When specified, this parameter indicates that a transaction will be marked as MOTO (Mail Order Telephone Order) and.
                public var moto: Bool?
                /// Selected network to process this PaymentIntent on.
                public var network: Network?
                /// Request ability to capture beyond the standard authorization validity window for this PaymentIntent.
                public var requestExtendedAuthorization: RequestExtendedAuthorization?
                /// Request ability to increment the authorization for this PaymentIntent.
                public var requestIncrementalAuthorization: RequestIncrementalAuthorization?
                /// Request ability to make multiple captures for this PaymentIntent.
                public var requestMulticapture: RequestMulticapture?
                /// Request ability to overcapture for this PaymentIntent.
                public var requestOvercapture: RequestOvercapture?
                /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                public var requestThreeDSecure: RequestThreeDSecure?
                /// When enabled, using a card that is attached to a customer will require the CVC to be provided again (i.e.
                public var requireCvcRecollection: Bool?
                /// Set to indicate the future transaction type usage for the card being set up.
                public var setupCredentialUsage: SetupCredentialUsage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Provides information about a card payment that customers see on their statements.
                public var statementDescriptorSuffixKana: String?
                /// Provides information about a card payment that customers see on their statements.
                public var statementDescriptorSuffixKanji: String?
                /// Use this parameter in scenarios where you collect card details and charge them later.
                public var storedCredentialUsage: StoredCredentialUsage?
                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public var threeDSecure: ThreeDSecure?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    cvcToken: String? = nil,
                    installments: Installments? = nil,
                    mandateOptions: MandateOptions? = nil,
                    moto: Bool? = nil,
                    network: Network? = nil,
                    requestExtendedAuthorization: RequestExtendedAuthorization? = nil,
                    requestIncrementalAuthorization: RequestIncrementalAuthorization? = nil,
                    requestMulticapture: RequestMulticapture? = nil,
                    requestOvercapture: RequestOvercapture? = nil,
                    requestThreeDSecure: RequestThreeDSecure? = nil,
                    requireCvcRecollection: Bool? = nil,
                    setupCredentialUsage: SetupCredentialUsage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    statementDescriptorSuffixKana: String? = nil,
                    statementDescriptorSuffixKanji: String? = nil,
                    storedCredentialUsage: StoredCredentialUsage? = nil,
                    threeDSecure: ThreeDSecure? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.cvcToken = cvcToken
                    self.installments = installments
                    self.mandateOptions = mandateOptions
                    self.moto = moto
                    self.network = network
                    self.requestExtendedAuthorization = requestExtendedAuthorization
                    self.requestIncrementalAuthorization = requestIncrementalAuthorization
                    self.requestMulticapture = requestMulticapture
                    self.requestOvercapture = requestOvercapture
                    self.requestThreeDSecure = requestThreeDSecure
                    self.requireCvcRecollection = requireCvcRecollection
                    self.setupCredentialUsage = setupCredentialUsage
                    self.setupFutureUsage = setupFutureUsage
                    self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
                    self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
                    self.storedCredentialUsage = storedCredentialUsage
                    self.threeDSecure = threeDSecure
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum Network: String, Codable, Hashable, Sendable {
                    case amex
                    case cartesBancaires = "cartes_bancaires"
                    case diners
                    case discover
                    case eftposAu = "eftpos_au"
                    case girocard
                    case interac
                    case jcb
                    case link
                    case mastercard
                    case unionpay
                    case unknown
                    case visa
                }

                public enum RequestExtendedAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestIncrementalAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestMulticapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestOvercapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestThreeDSecure: String, Codable, Hashable, Sendable {
                    case `any`
                    case automatic
                    case challenge
                }

                public enum SetupCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum StoredCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                /// Installment configuration for payments attempted on this PaymentIntent.
                public struct Installments: Codable, Hashable, Sendable {
                    /// Setting to true enables installments for this PaymentIntent.
                    public var enabled: Bool?
                    /// The selected installment plan to use for this payment attempt.
                    public var plan: Stripe.Clearable<Plan>?

                    public init(
                        enabled: Bool? = nil,
                        plan: Stripe.Clearable<Plan>? = nil
                    ) {
                        self.enabled = enabled
                        self.plan = plan
                    }

                    public struct Plan: Codable, Hashable, Sendable {
                        /// For `fixed_count` installment plans, this is required.
                        public var count: Int?
                        /// For `fixed_count` installment plans, this is required.
                        public var interval: String?
                        /// Type of installment plan, one of `fixed_count`, `bonus`, or `revolving`.
                        public var `type`: Type

                        public init(
                            count: Int? = nil,
                            interval: String? = nil,
                            `type`: Type
                        ) {
                            self.count = count
                            self.interval = interval
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case bonus
                            case fixedCount = "fixed_count"
                            case revolving
                        }
                    }
                }

                /// Configuration options for setting up an eMandate for cards issued in India.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments, specified in the presentment currency.
                    public var amount: Int
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?
                    /// Specifies payment frequency.
                    public var interval: Interval
                    /// The number of intervals between payments.
                    public var intervalCount: Int?
                    /// Unique identifier for the mandate or subscription.
                    public var reference: String
                    /// Start date of the mandate or subscription.
                    public var startDate: Date
                    /// Specifies the type of mandates supported.
                    public var supportedTypes: [String]?

                    public init(
                        amount: Int,
                        amountType: AmountType,
                        description: String? = nil,
                        endDate: Date? = nil,
                        interval: Interval,
                        intervalCount: Int? = nil,
                        reference: String,
                        startDate: Date,
                        supportedTypes: [String]? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.reference = reference
                        self.startDate = startDate
                        self.supportedTypes = supportedTypes
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case sporadic
                        case week
                        case year
                    }
                }

                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public struct ThreeDSecure: Codable, Hashable, Sendable {
                    /// The `transStatus` returned from the card Issuer’s ACS in the ARes.
                    public var aresTransStatus: AresTransStatus?
                    /// The cryptogram, also known as the "authentication value" (AAV, CAVV or AEVV).
                    public var cryptogram: String
                    /// The Electronic Commerce Indicator (ECI) is returned by your 3D Secure provider and indicates what degree of.
                    public var electronicCommerceIndicator: ElectronicCommerceIndicator?
                    /// The exemption requested via 3DS and accepted by the issuer at authentication time.
                    public var exemptionIndicator: ExemptionIndicator?
                    /// Network specific 3DS fields.
                    public var networkOptions: NetworkOptions?
                    /// The challenge indicator (`threeDSRequestorChallengeInd`) which was requested in the AReq sent to the card Issuer's.
                    public var requestorChallengeIndicator: String?
                    /// For 3D Secure 1, the XID.
                    public var transactionId: String
                    /// The version of 3D Secure that was performed.
                    public var version: Version

                    public init(
                        aresTransStatus: AresTransStatus? = nil,
                        cryptogram: String,
                        electronicCommerceIndicator: ElectronicCommerceIndicator? = nil,
                        exemptionIndicator: ExemptionIndicator? = nil,
                        networkOptions: NetworkOptions? = nil,
                        requestorChallengeIndicator: String? = nil,
                        transactionId: String,
                        version: Version
                    ) {
                        self.aresTransStatus = aresTransStatus
                        self.cryptogram = cryptogram
                        self.electronicCommerceIndicator = electronicCommerceIndicator
                        self.exemptionIndicator = exemptionIndicator
                        self.networkOptions = networkOptions
                        self.requestorChallengeIndicator = requestorChallengeIndicator
                        self.transactionId = transactionId
                        self.version = version
                    }

                    public enum AresTransStatus: String, Codable, Hashable, Sendable {
                        case A
                        case C
                        case I
                        case N
                        case R
                        case U
                        case Y
                    }

                    public enum ElectronicCommerceIndicator: String, Codable, Hashable, Sendable {
                        case value01 = "01"
                        case value02 = "02"
                        case value05 = "05"
                        case value06 = "06"
                        case value07 = "07"
                    }

                    public enum ExemptionIndicator: String, Codable, Hashable, Sendable {
                        case lowRisk = "low_risk"
                        case none
                    }

                    public enum Version: String, Codable, Hashable, Sendable {
                        case value1_0_2 = "1.0.2"
                        case value2_1_0 = "2.1.0"
                        case value2_2_0 = "2.2.0"
                        case value2_3_0 = "2.3.0"
                        case value2_3_1 = "2.3.1"
                    }

                    /// Network specific 3DS fields.
                    public struct NetworkOptions: Codable, Hashable, Sendable {
                        /// Cartes Bancaires-specific 3DS fields.
                        public var cartesBancaires: CartesBancaires?

                        public init(
                            cartesBancaires: CartesBancaires? = nil
                        ) {
                            self.cartesBancaires = cartesBancaires
                        }

                        /// Cartes Bancaires-specific 3DS fields.
                        public struct CartesBancaires: Codable, Hashable, Sendable {
                            /// The cryptogram calculation algorithm used by the card Issuer's ACS to calculate the Authentication cryptogram.
                            public var cbAvalgo: CbAvalgo
                            /// The exemption indicator returned from Cartes Bancaires in the ARes.
                            public var cbExemption: String?
                            /// The risk score returned from Cartes Bancaires in the ARes.
                            public var cbScore: Int?

                            public init(
                                cbAvalgo: CbAvalgo,
                                cbExemption: String? = nil,
                                cbScore: Int? = nil
                            ) {
                                self.cbAvalgo = cbAvalgo
                                self.cbExemption = cbExemption
                                self.cbScore = cbScore
                            }

                            public enum CbAvalgo: String, Codable, Hashable, Sendable {
                                case value0 = "0"
                                case value1 = "1"
                                case value2 = "2"
                                case value3 = "3"
                                case value4 = "4"
                                case A
                            }
                        }
                    }
                }
            }

            public struct CardPresent: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Request ability to capture this payment beyond the standard authorization validity window.
                public var requestExtendedAuthorization: Bool?
                /// Request ability to increment this PaymentIntent if the combination of MCC and card brand is eligible.
                public var requestIncrementalAuthorizationSupport: Bool?
                /// Network routing priority on co-branded EMV cards supporting domestic debit and international card schemes.
                public var routing: Routing?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    requestExtendedAuthorization: Bool? = nil,
                    requestIncrementalAuthorizationSupport: Bool? = nil,
                    routing: Routing? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.requestExtendedAuthorization = requestExtendedAuthorization
                    self.requestIncrementalAuthorizationSupport = requestIncrementalAuthorizationSupport
                    self.routing = routing
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case manual
                    case manualPreferred = "manual_preferred"
                }

                /// Network routing priority on co-branded EMV cards supporting domestic debit and international card schemes.
                public struct Routing: Codable, Hashable, Sendable {
                    /// Routing requested priority.
                    public var requestedPriority: RequestedPriority?

                    public init(
                        requestedPriority: RequestedPriority? = nil
                    ) {
                        self.requestedPriority = requestedPriority
                    }

                    public enum RequestedPriority: String, Codable, Hashable, Sendable {
                        case domestic
                        case international
                    }
                }
            }

            public struct Cashapp: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Crypto: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct CustomerBalance: Codable, Hashable, Sendable {
                /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                public var bankTransfer: BankTransfer?
                /// The funding method type to be used when there are not enough funds in the customer balance.
                public var fundingType: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    bankTransfer: BankTransfer? = nil,
                    fundingType: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.bankTransfer = bankTransfer
                    self.fundingType = fundingType
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                public struct BankTransfer: Codable, Hashable, Sendable {
                    /// Configuration for the eu_bank_transfer funding type.
                    public var euBankTransfer: EuBankTransfer?
                    /// List of address types that should be returned in the financial_addresses response.
                    public var requestedAddressTypes: [RequestedAddressTypes]?
                    /// The list of bank transfer types that this PaymentIntent is allowed to use for funding Permitted values include.
                    public var `type`: Type

                    public init(
                        euBankTransfer: EuBankTransfer? = nil,
                        requestedAddressTypes: [RequestedAddressTypes]? = nil,
                        `type`: Type
                    ) {
                        self.euBankTransfer = euBankTransfer
                        self.requestedAddressTypes = requestedAddressTypes
                        self.`type` = `type`
                    }

                    public enum RequestedAddressTypes: String, Codable, Hashable, Sendable {
                        case aba
                        case iban
                        case sepa
                        case sortCode = "sort_code"
                        case spei
                        case swift
                        case zengin
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case euBankTransfer = "eu_bank_transfer"
                        case gbBankTransfer = "gb_bank_transfer"
                        case jpBankTransfer = "jp_bank_transfer"
                        case mxBankTransfer = "mx_bank_transfer"
                        case usBankTransfer = "us_bank_transfer"
                    }

                    /// Configuration for the eu_bank_transfer funding type.
                    public struct EuBankTransfer: Codable, Hashable, Sendable {
                        /// The desired country code of the bank account information.
                        public var country: String

                        public init(
                            country: String
                        ) {
                            self.country = country
                        }
                    }
                }
            }

            public struct Eps: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Fpx: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Giropay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Grabpay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Ideal: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct KakaoPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Klarna: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// On-demand details if setting up or charging an on-demand payment.
                public var onDemand: OnDemand?
                /// Preferred language of the Klarna authorization page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Subscription details if setting up or charging a subscription.
                public var subscriptions: Stripe.Clearable<[Subscriptions]>?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    onDemand: OnDemand? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    subscriptions: Stripe.Clearable<[Subscriptions]>? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.onDemand = onDemand
                    self.preferredLocale = preferredLocale
                    self.setupFutureUsage = setupFutureUsage
                    self.subscriptions = subscriptions
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deCH = "de-CH"
                    case deDE = "de-DE"
                    case elGR = "el-GR"
                    case enAT = "en-AT"
                    case enAU = "en-AU"
                    case enBE = "en-BE"
                    case enCA = "en-CA"
                    case enCH = "en-CH"
                    case enCZ = "en-CZ"
                    case enDE = "en-DE"
                    case enDK = "en-DK"
                    case enES = "en-ES"
                    case enFI = "en-FI"
                    case enFR = "en-FR"
                    case enGB = "en-GB"
                    case enGR = "en-GR"
                    case enIE = "en-IE"
                    case enIT = "en-IT"
                    case enNL = "en-NL"
                    case enNO = "en-NO"
                    case enNZ = "en-NZ"
                    case enPL = "en-PL"
                    case enPT = "en-PT"
                    case enRO = "en-RO"
                    case enSE = "en-SE"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case esUS = "es-US"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frCA = "fr-CA"
                    case frCH = "fr-CH"
                    case frFR = "fr-FR"
                    case itCH = "it-CH"
                    case itIT = "it-IT"
                    case nbNO = "nb-NO"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case roRO = "ro-RO"
                    case svFI = "sv-FI"
                    case svSE = "sv-SE"
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// On-demand details if setting up or charging an on-demand payment.
                public struct OnDemand: Codable, Hashable, Sendable {
                    /// Your average amount value.
                    public var averageAmount: Int?
                    /// The maximum value you may charge a customer per purchase.
                    public var maximumAmount: Int?
                    /// The lowest or minimum value you may charge a customer per purchase.
                    public var minimumAmount: Int?
                    /// Interval at which the customer is making purchases.
                    public var purchaseInterval: PurchaseInterval?
                    /// The number of `purchase_interval` between charges.
                    public var purchaseIntervalCount: Int?

                    public init(
                        averageAmount: Int? = nil,
                        maximumAmount: Int? = nil,
                        minimumAmount: Int? = nil,
                        purchaseInterval: PurchaseInterval? = nil,
                        purchaseIntervalCount: Int? = nil
                    ) {
                        self.averageAmount = averageAmount
                        self.maximumAmount = maximumAmount
                        self.minimumAmount = minimumAmount
                        self.purchaseInterval = purchaseInterval
                        self.purchaseIntervalCount = purchaseIntervalCount
                    }

                    public enum PurchaseInterval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }
                }

                public struct Subscriptions: Codable, Hashable, Sendable {
                    /// Unit of time between subscription charges.
                    public var interval: Interval
                    /// The number of intervals (specified in the `interval` attribute) between subscription charges.
                    public var intervalCount: Int?
                    /// Name for subscription.
                    public var name: String?
                    /// Describes the upcoming charge for this subscription.
                    public var nextBilling: NextBilling?
                    /// A non-customer-facing reference to correlate subscription charges in the Klarna app.
                    public var reference: String

                    public init(
                        interval: Interval,
                        intervalCount: Int? = nil,
                        name: String? = nil,
                        nextBilling: NextBilling? = nil,
                        reference: String
                    ) {
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.name = name
                        self.nextBilling = nextBilling
                        self.reference = reference
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }

                    /// Describes the upcoming charge for this subscription.
                    public struct NextBilling: Codable, Hashable, Sendable {
                        /// The amount of the next charge for the subscription.
                        public var amount: Int
                        /// The date of the next charge for the subscription in YYYY-MM-DD format.
                        public var date: String

                        public init(
                            amount: Int,
                            date: String
                        ) {
                            self.amount = amount
                            self.date = date
                        }
                    }
                }
            }

            public struct Konbini: Codable, Hashable, Sendable {
                /// An optional 10 to 11 digit numeric-only string determining the confirmation code at applicable convenience stores.
                public var confirmationNumber: String?
                /// The number of calendar days (between 1 and 60) after which Konbini payment instructions will expire.
                public var expiresAfterDays: Stripe.Clearable<Int>?
                /// The timestamp at which the Konbini payment instructions will expire.
                public var expiresAt: Stripe.Clearable<Date>?
                /// A product descriptor of up to 22 characters, which will appear to customers at the convenience store.
                public var productDescription: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    confirmationNumber: String? = nil,
                    expiresAfterDays: Stripe.Clearable<Int>? = nil,
                    expiresAt: Stripe.Clearable<Date>? = nil,
                    productDescription: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.confirmationNumber = confirmationNumber
                    self.expiresAfterDays = expiresAfterDays
                    self.expiresAt = expiresAt
                    self.productDescription = productDescription
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct KrCard: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Link: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// [Deprecated] This is a legacy parameter that no longer has any function.
                public var persistentToken: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    persistentToken: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.persistentToken = persistentToken
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct MbWay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Mobilepay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Multibanco: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct NaverPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Oxxo: Codable, Hashable, Sendable {
                /// The number of calendar days before an OXXO voucher expires.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct P24: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?
                /// Confirm that the payer has accepted the P24 terms and conditions.
                public var tosShownAndAccepted: Bool?

                public init(
                    setupFutureUsage: String? = nil,
                    tosShownAndAccepted: Bool? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.tosShownAndAccepted = tosShownAndAccepted
                }
            }

            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Payco: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Paynow: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Paypal: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Preferred locale of the PayPal checkout page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// A reference of the PayPal transaction visible to customer which is mapped to PayPal's invoice ID.
                public var reference: String?
                /// The risk correlation ID for an on-session payment using a saved PayPal payment method.
                public var riskCorrelationId: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    reference: String? = nil,
                    riskCorrelationId: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.preferredLocale = preferredLocale
                    self.reference = reference
                    self.riskCorrelationId = riskCorrelationId
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deDE = "de-DE"
                    case deLU = "de-LU"
                    case elGR = "el-GR"
                    case enGB = "en-GB"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frFR = "fr-FR"
                    case frLU = "fr-LU"
                    case huHU = "hu-HU"
                    case itIT = "it-IT"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case skSK = "sk-SK"
                    case svSE = "sv-SE"
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Payto: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount that will be collected.
                    public var amount: Stripe.Clearable<Int>?
                    /// The type of amount that will be collected.
                    public var amountType: AmountType?
                    /// Date, in YYYY-MM-DD format, after which payments will not be collected.
                    public var endDate: String?
                    /// The periodicity at which payments will be collected.
                    public var paymentSchedule: PaymentSchedule?
                    /// The number of payments that will be made during a payment period.
                    public var paymentsPerPeriod: Stripe.Clearable<Int>?
                    /// The purpose for which payments are made.
                    public var purpose: Purpose?

                    public init(
                        amount: Stripe.Clearable<Int>? = nil,
                        amountType: AmountType? = nil,
                        endDate: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        paymentsPerPeriod: Stripe.Clearable<Int>? = nil,
                        purpose: Purpose? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.endDate = endDate
                        self.paymentSchedule = paymentSchedule
                        self.paymentsPerPeriod = paymentsPerPeriod
                        self.purpose = purpose
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case value = ""
                        case fixed
                        case maximum
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case value = ""
                        case adhoc
                        case annual
                        case daily
                        case fortnightly
                        case monthly
                        case quarterly
                        case semiAnnual = "semi_annual"
                        case weekly
                    }

                    public enum Purpose: String, Codable, Hashable, Sendable {
                        case value = ""
                        case dependantSupport = "dependant_support"
                        case government
                        case loan
                        case mortgage
                        case other
                        case pension
                        case personal
                        case retail
                        case salary
                        case tax
                        case utility
                    }
                }
            }

            public struct Pix: Codable, Hashable, Sendable {
                /// Determines if the amount includes the IOF tax.
                public var amountIncludesIof: AmountIncludesIof?
                /// The number of seconds after PaymentIntent confirmation when the Pix expires (between 60 and 1209600, inclusive).
                public var expiresAfterSeconds: Int?
                /// The absolute Unix timestamp at which the Pix expires, between 60 and 1209600 seconds from the current time.
                public var expiresAt: Date?
                /// Additional fields for mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    amountIncludesIof: AmountIncludesIof? = nil,
                    expiresAfterSeconds: Int? = nil,
                    expiresAt: Date? = nil,
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.amountIncludesIof = amountIncludesIof
                    self.expiresAfterSeconds = expiresAfterSeconds
                    self.expiresAt = expiresAt
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                    case always
                    case never
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for mandate creation.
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

                    public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                        case always
                        case never
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case halfyearly
                        case monthly
                        case quarterly
                        case weekly
                        case yearly
                    }
                }
            }

            public struct Promptpay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct RevolutPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct SamsungPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Satispay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Scalapay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?

                public init(
                    captureMethod: CaptureMethod? = nil
                ) {
                    self.captureMethod = captureMethod
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct SepaDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Prefix used to generate the Mandate reference.
                    public var referencePrefix: String?

                    public init(
                        referencePrefix: String? = nil
                    ) {
                        self.referencePrefix = referencePrefix
                    }
                }
            }

            public struct Sequra: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Sofort: Codable, Hashable, Sendable {
                /// Language shown to the payer on redirect.
                public var preferredLanguage: PreferredLanguage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    preferredLanguage: PreferredLanguage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.preferredLanguage = preferredLanguage
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum PreferredLanguage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case de
                    case en
                    case es
                    case fr
                    case it
                    case nl
                    case pl
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Sunbit: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Swish: Codable, Hashable, Sendable {
                /// A reference for this payment to be displayed in the Swish app.
                public var reference: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    reference: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.reference = reference
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Twint: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
                public var mandateOptions: MandateOptions?
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Configuration options for setting up an eMandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments.
                    public var amount: Int?
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType?
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?

                    public init(
                        amount: Int? = nil,
                        amountType: AmountType? = nil,
                        description: String? = nil,
                        endDate: Date? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }
                }
            }

            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Additional fields for Financial Connections Session creation.
                public var financialConnections: FinancialConnections?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Additional fields for network related functions.
                public var networks: Networks?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// The purpose of the transaction.
                public var transactionPurpose: TransactionPurpose?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    financialConnections: FinancialConnections? = nil,
                    mandateOptions: MandateOptions? = nil,
                    networks: Networks? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil,
                    transactionPurpose: TransactionPurpose? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.financialConnections = financialConnections
                    self.mandateOptions = mandateOptions
                    self.networks = networks
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                    self.transactionPurpose = transactionPurpose
                    self.verificationMethod = verificationMethod
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum TransactionPurpose: String, Codable, Hashable, Sendable {
                    case value = ""
                    case goods
                    case other
                    case services
                    case unspecified
                }

                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                    case microdeposits
                }

                /// Additional fields for Financial Connections Session creation.
                public struct FinancialConnections: Codable, Hashable, Sendable {
                    /// Provide filters for the linked accounts that the customer can select for the payment method.
                    public var filters: Filters?
                    /// The list of permissions to request.
                    public var permissions: [Permissions]?
                    /// List of data features that you would like to retrieve upon account creation.
                    public var prefetch: [Prefetch]?
                    /// For webview integrations only.
                    public var returnUrl: String?

                    public init(
                        filters: Filters? = nil,
                        permissions: [Permissions]? = nil,
                        prefetch: [Prefetch]? = nil,
                        returnUrl: String? = nil
                    ) {
                        self.filters = filters
                        self.permissions = permissions
                        self.prefetch = prefetch
                        self.returnUrl = returnUrl
                    }

                    public enum Permissions: String, Codable, Hashable, Sendable {
                        case balances
                        case ownership
                        case paymentMethod = "payment_method"
                        case transactions
                    }

                    public enum Prefetch: String, Codable, Hashable, Sendable {
                        case balances
                        case ownership
                        case transactions
                    }

                    /// Provide filters for the linked accounts that the customer can select for the payment method.
                    public struct Filters: Codable, Hashable, Sendable {
                        /// The account subcategories to use to filter for selectable accounts.
                        public var accountSubcategories: [AccountSubcategories]?

                        public init(
                            accountSubcategories: [AccountSubcategories]? = nil
                        ) {
                            self.accountSubcategories = accountSubcategories
                        }

                        public enum AccountSubcategories: String, Codable, Hashable, Sendable {
                            case checking
                            case savings
                        }
                    }
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// The method used to collect offline mandate customer acceptance.
                    public var collectionMethod: CollectionMethod?

                    public init(
                        collectionMethod: CollectionMethod? = nil
                    ) {
                        self.collectionMethod = collectionMethod
                    }

                    public enum CollectionMethod: String, Codable, Hashable, Sendable {
                        case value = ""
                        case paper
                    }
                }

                /// Additional fields for network related functions.
                public struct Networks: Codable, Hashable, Sendable {
                    /// Triggers validations to run across the selected networks.
                    public var requested: [Requested]?

                    public init(
                        requested: [Requested]? = nil
                    ) {
                        self.requested = requested
                    }

                    public enum Requested: String, Codable, Hashable, Sendable {
                        case ach
                        case usDomesticWire = "us_domestic_wire"
                    }
                }
            }

            public struct WechatPay: Codable, Hashable, Sendable {
                /// The app ID registered with WeChat Pay.
                public var appId: String?
                /// The client type that the end customer will pay from.
                public var client: Client?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    appId: String? = nil,
                    client: Client? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.appId = appId
                    self.client = client
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum Client: String, Codable, Hashable, Sendable {
                    case android
                    case ios
                    case web
                }
            }

            public struct Zip: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }
        }

        /// Options to configure Radar.
        public struct RadarOptions: Codable, Hashable, Sendable {
            /// The referrer URL of the current checkout session.
            public var referrer: String?
            /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
            public var session: String?

            public init(
                referrer: String? = nil,
                session: String? = nil
            ) {
                self.referrer = referrer
                self.session = session
            }
        }

        public struct Shipping: Codable, Hashable, Sendable {
            /// Shipping address.
            public var address: Address
            /// The delivery service that shipped a physical product, such as Fedex, UPS, USPS, etc.
            public var carrier: String?
            /// Recipient name.
            public var name: String
            /// Recipient phone (including extension).
            public var phone: String?
            /// The tracking number for a physical product, obtained from the delivery service.
            public var trackingNumber: String?

            public init(
                address: Address,
                carrier: String? = nil,
                name: String,
                phone: String? = nil,
                trackingNumber: String? = nil
            ) {
                self.address = address
                self.carrier = carrier
                self.name = name
                self.phone = phone
                self.trackingNumber = trackingNumber
            }

            /// Shipping address.
            public struct Address: Codable, Hashable, Sendable {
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

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}

// POST /v1/payment_intents
extension Stripe.PaymentIntents.PaymentIntent.Create {
    public struct Request: Codable, Hashable, Sendable {
        /// The list of payment method types allowed for use with this payment.
        public var allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]?
        /// Amount intended to be collected by this PaymentIntent.
        public var amount: Int
        /// Provides industry-specific information about the amount.
        public var amountDetails: AmountDetails?
        /// The amount of the application fee (if any) that will be requested to be applied to the payment and transferred to the.
        public var applicationFeeAmount: Int?
        /// When you enable this parameter, this PaymentIntent accepts payment methods that you enable in the Dashboard and that.
        public var automaticPaymentMethods: AutomaticPaymentMethods?
        /// Controls when the funds will be captured from the customer's account.
        public var captureMethod: CaptureMethod?
        /// Set to `true` to attempt to confirm this PaymentIntent immediately.
        public var confirm: Bool?
        /// Describes whether we can confirm this PaymentIntent automatically, or if it requires customer action to confirm the.
        public var confirmationMethod: ConfirmationMethod?
        /// ID of the ConfirmationToken used to confirm this PaymentIntent.
        public var confirmationToken: String?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency
        /// ID of the Customer this PaymentIntent belongs to, if one exists.
        public var customer: String?
        /// ID of the Account representing the customer that this PaymentIntent belongs to, if one exists.
        public var customerAccount: String?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// Set to `true` to fail the payment attempt if the PaymentIntent transitions into `requires_action`.
        public var errorOnRequiresAction: Bool?
        /// The list of payment method types to exclude from use with this payment.
        public var excludedPaymentMethodTypes: [ExcludedPaymentMethodTypes]?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Automations to be run during the PaymentIntent lifecycle.
        public var hooks: Hooks?
        /// ID of the mandate that's used for this payment.
        public var mandate: String?
        /// This hash contains details about the Mandate to create.
        public var mandateData: Stripe.Clearable<MandateData>?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Set to `true` to indicate that the customer isn't in your checkout flow during this payment attempt and can't.
        public var offSession: OffSession?
        /// The Stripe account ID that these funds are intended for.
        public var onBehalfOf: String?
        /// Provides industry-specific information about the charge.
        public var paymentDetails: PaymentDetails?
        /// The ID of a PaymentMethod to attach to this PaymentIntent.
        public var paymentMethod: String?
        /// The ID of the payment method configuration to use with this PaymentIntent.
        public var paymentMethodConfiguration: String?
        /// If provided, this hash will be used to create a PaymentMethod.
        public var paymentMethodData: PaymentMethodData?
        /// Payment method-specific configuration for this PaymentIntent.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// Options to configure Radar.
        public var radarOptions: RadarOptions?
        /// Email address to send the receipt to.
        public var receiptEmail: String?
        /// The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app.
        public var returnUrl: String?
        /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
        public var setupFutureUsage: SetupFutureUsage?
        /// Shipping information for this PaymentIntent.
        public var shipping: Shipping?
        /// Text that appears on the customer's statement as the statement descriptor for a non-card charge.
        public var statementDescriptor: String?
        /// Provides information about a card charge.
        public var statementDescriptorSuffix: String?
        /// The parameters that you can use to automatically create a Transfer.
        public var transferData: TransferData?
        /// A string that identifies the resulting payment as part of a group.
        public var transferGroup: String?
        /// Set to `true` when confirming server-side and using Stripe.js, iOS, or Android client-side SDKs to handle the next.
        public var useStripeSdk: Bool?

        public init(
            allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]? = nil,
            amount: Int,
            amountDetails: AmountDetails? = nil,
            applicationFeeAmount: Int? = nil,
            automaticPaymentMethods: AutomaticPaymentMethods? = nil,
            captureMethod: CaptureMethod? = nil,
            confirm: Bool? = nil,
            confirmationMethod: ConfirmationMethod? = nil,
            confirmationToken: String? = nil,
            currency: Stripe.Currency,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            errorOnRequiresAction: Bool? = nil,
            excludedPaymentMethodTypes: [ExcludedPaymentMethodTypes]? = nil,
            expand: [String]? = nil,
            hooks: Hooks? = nil,
            mandate: String? = nil,
            mandateData: Stripe.Clearable<MandateData>? = nil,
            metadata: [String: String]? = nil,
            offSession: OffSession? = nil,
            onBehalfOf: String? = nil,
            paymentDetails: PaymentDetails? = nil,
            paymentMethod: String? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: PaymentMethodData? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            radarOptions: RadarOptions? = nil,
            receiptEmail: String? = nil,
            returnUrl: String? = nil,
            setupFutureUsage: SetupFutureUsage? = nil,
            shipping: Shipping? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: TransferData? = nil,
            transferGroup: String? = nil,
            useStripeSdk: Bool? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amount = amount
            self.amountDetails = amountDetails
            self.applicationFeeAmount = applicationFeeAmount
            self.automaticPaymentMethods = automaticPaymentMethods
            self.captureMethod = captureMethod
            self.confirm = confirm
            self.confirmationMethod = confirmationMethod
            self.confirmationToken = confirmationToken
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.errorOnRequiresAction = errorOnRequiresAction
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.hooks = hooks
            self.mandate = mandate
            self.mandateData = mandateData
            self.metadata = metadata
            self.offSession = offSession
            self.onBehalfOf = onBehalfOf
            self.paymentDetails = paymentDetails
            self.paymentMethod = paymentMethod
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.radarOptions = radarOptions
            self.receiptEmail = receiptEmail
            self.returnUrl = returnUrl
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
            self.useStripeSdk = useStripeSdk
        }

        public enum AllowedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case acssDebit = "acss_debit"
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case amazonPay = "amazon_pay"
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case bokuPromptpay = "boku_promptpay"
            case boleto
            case capchasePay = "capchase_pay"
            case card
            case cardPresent = "card_present"
            case cashapp
            case checkScan = "check_scan"
            case clickToPay = "click_to_pay"
            case crypto
            case customerBalance = "customer_balance"
            case demoPay = "demo_pay"
            case duitnow
            case dummyAuthPush = "dummy_auth_push"
            case dummyPassthroughCard = "dummy_passthrough_card"
            case edenred
            case eps
            case fpx
            case gcash
            case getbalance
            case giftCard = "gift_card"
            case giropay
            case gopay
            case grabpay
            case idBankTransfer = "id_bank_transfer"
            case ideal
            case interacPresent = "interac_present"
            case kakaoPay = "kakao_pay"
            case klarna
            case knet
            case konbini
            case krCard = "kr_card"
            case krMarket = "kr_market"
            case kriya
            case link
            case mbWay = "mb_way"
            case mobilepay
            case momo
            case mondu
            case multibanco
            case naverPay = "naver_pay"
            case netbanking
            case ngBank = "ng_bank"
            case ngBankTransfer = "ng_bank_transfer"
            case ngCard = "ng_card"
            case ngMarket = "ng_market"
            case ngUssd = "ng_ussd"
            case ngWallet = "ng_wallet"
            case nzBankAccount = "nz_bank_account"
            case octopus
            case oxxo
            case p24
            case paperCheck = "paper_check"
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case qris
            case rechnung
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case shopPay = "shop_pay"
            case shopeepay
            case sofort
            case southKoreaMarket = "south_korea_market"
            case stripeBalance = "stripe_balance"
            case sunbit
            case swish
            case tamara
            case testPay = "test_pay"
            case touchNGo = "touch_n_go"
            case truemoney
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case usCashVoucher = "us_cash_voucher"
            case vipps
            case wechatPay = "wechat_pay"
            case wero
            case zip
        }

        public enum CaptureMethod: String, Codable, Hashable, Sendable {
            case automatic
            case automaticAsync = "automatic_async"
            case manual
        }

        public enum ConfirmationMethod: String, Codable, Hashable, Sendable {
            case automatic
            case manual
        }

        public enum ExcludedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case acssDebit = "acss_debit"
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case amazonPay = "amazon_pay"
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case boleto
            case card
            case cashapp
            case crypto
            case customerBalance = "customer_balance"
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case kakaoPay = "kakao_pay"
            case klarna
            case konbini
            case krCard = "kr_card"
            case mbWay = "mb_way"
            case mobilepay
            case multibanco
            case naverPay = "naver_pay"
            case nzBankAccount = "nz_bank_account"
            case oxxo
            case p24
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case sofort
            case sunbit
            case swish
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case wechatPay = "wechat_pay"
            case zip
        }

        public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
            case offSession = "off_session"
            case onSession = "on_session"
        }

        /// Provides industry-specific information about the amount.
        public struct AmountDetails: Codable, Hashable, Sendable {
            /// The total discount applied on the transaction represented in the smallest currency unit.
            public var discountAmount: Stripe.Clearable<Int>?
            /// Set to `false` to return arithmetic validation errors in the response without failing the request.
            public var enforceArithmeticValidation: Bool?
            /// A list of line items, each containing information about a product in the PaymentIntent.
            public var lineItems: Stripe.Clearable<[LineItems]>?
            /// Contains information about the shipping portion of the amount.
            public var shipping: Stripe.Clearable<Shipping>?
            /// Contains information about the tax portion of the amount.
            public var tax: Stripe.Clearable<Tax>?

            public init(
                discountAmount: Stripe.Clearable<Int>? = nil,
                enforceArithmeticValidation: Bool? = nil,
                lineItems: Stripe.Clearable<[LineItems]>? = nil,
                shipping: Stripe.Clearable<Shipping>? = nil,
                tax: Stripe.Clearable<Tax>? = nil
            ) {
                self.discountAmount = discountAmount
                self.enforceArithmeticValidation = enforceArithmeticValidation
                self.lineItems = lineItems
                self.shipping = shipping
                self.tax = tax
            }

            public struct LineItems: Codable, Hashable, Sendable {
                /// The discount applied on this line item represented in the smallest currency unit.
                public var discountAmount: Int?
                /// Payment method-specific information for line items.
                public var paymentMethodOptions: PaymentMethodOptions?
                /// The product code of the line item, such as an SKU.
                public var productCode: String?
                /// The product name of the line item.
                public var productName: String
                /// The quantity of items.
                public var quantity: Int
                /// Contains information about the tax on the item.
                public var tax: Tax?
                /// The unit cost of the line item represented in the smallest currency unit.
                public var unitCost: Int
                /// A unit of measure for the line item, such as gallons, feet, meters, etc.
                public var unitOfMeasure: String?

                public init(
                    discountAmount: Int? = nil,
                    paymentMethodOptions: PaymentMethodOptions? = nil,
                    productCode: String? = nil,
                    productName: String,
                    quantity: Int,
                    tax: Tax? = nil,
                    unitCost: Int,
                    unitOfMeasure: String? = nil
                ) {
                    self.discountAmount = discountAmount
                    self.paymentMethodOptions = paymentMethodOptions
                    self.productCode = productCode
                    self.productName = productName
                    self.quantity = quantity
                    self.tax = tax
                    self.unitCost = unitCost
                    self.unitOfMeasure = unitOfMeasure
                }

                /// Payment method-specific information for line items.
                public struct PaymentMethodOptions: Codable, Hashable, Sendable {
                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public var card: Card?
                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public var cardPresent: CardPresent?
                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public var klarna: Klarna?
                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public var paypal: Paypal?

                    public init(
                        card: Card? = nil,
                        cardPresent: CardPresent? = nil,
                        klarna: Klarna? = nil,
                        paypal: Paypal? = nil
                    ) {
                        self.card = card
                        self.cardPresent = cardPresent
                        self.klarna = klarna
                        self.paypal = paypal
                    }

                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public struct Card: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public struct CardPresent: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public struct Klarna: Codable, Hashable, Sendable {
                        /// URL to an image for the product.
                        public var imageUrl: String?
                        /// URL to the product page.
                        public var productUrl: String?
                        /// Unique reference for this line item to correlate it with your system’s internal records.
                        public var reference: String?
                        /// Reference for the subscription this line item is for.
                        public var subscriptionReference: String?

                        public init(
                            imageUrl: String? = nil,
                            productUrl: String? = nil,
                            reference: String? = nil,
                            subscriptionReference: String? = nil
                        ) {
                            self.imageUrl = imageUrl
                            self.productUrl = productUrl
                            self.reference = reference
                            self.subscriptionReference = subscriptionReference
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public struct Paypal: Codable, Hashable, Sendable {
                        /// Type of the line item.
                        public var category: Category?
                        /// Description of the line item.
                        public var description: String?
                        /// The Stripe account ID of the connected account that sells the item.
                        public var soldBy: String?

                        public init(
                            category: Category? = nil,
                            description: String? = nil,
                            soldBy: String? = nil
                        ) {
                            self.category = category
                            self.description = description
                            self.soldBy = soldBy
                        }

                        public enum Category: String, Codable, Hashable, Sendable {
                            case digitalGoods = "digital_goods"
                            case donation
                            case physicalGoods = "physical_goods"
                        }
                    }
                }

                /// Contains information about the tax on the item.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The total amount of tax on a single line item represented in the smallest currency unit.
                    public var totalTaxAmount: Int

                    public init(
                        totalTaxAmount: Int
                    ) {
                        self.totalTaxAmount = totalTaxAmount
                    }
                }
            }

            public struct Shipping: Codable, Hashable, Sendable {
                /// If a physical good is being shipped, the cost of shipping represented in the smallest currency unit.
                public var amount: Stripe.Clearable<Int>?
                /// If a physical good is being shipped, the postal code of where it is being shipped from.
                public var fromPostalCode: String?
                /// If a physical good is being shipped, the postal code of where it is being shipped to.
                public var toPostalCode: String?

                public init(
                    amount: Stripe.Clearable<Int>? = nil,
                    fromPostalCode: String? = nil,
                    toPostalCode: String? = nil
                ) {
                    self.amount = amount
                    self.fromPostalCode = fromPostalCode
                    self.toPostalCode = toPostalCode
                }
            }

            public struct Tax: Codable, Hashable, Sendable {
                /// The total amount of tax on the transaction represented in the smallest currency unit.
                public var totalTaxAmount: Int

                public init(
                    totalTaxAmount: Int
                ) {
                    self.totalTaxAmount = totalTaxAmount
                }
            }
        }

        /// When you enable this parameter, this PaymentIntent accepts payment methods that you enable in the Dashboard and that.
        public struct AutomaticPaymentMethods: Codable, Hashable, Sendable {
            /// Controls whether this PaymentIntent will accept redirect-based payment methods.
            public var allowRedirects: AllowRedirects?
            /// Whether this feature is enabled.
            public var enabled: Bool

            public init(
                allowRedirects: AllowRedirects? = nil,
                enabled: Bool
            ) {
                self.allowRedirects = allowRedirects
                self.enabled = enabled
            }

            public enum AllowRedirects: String, Codable, Hashable, Sendable {
                case always
                case never
            }
        }

        /// Automations to be run during the PaymentIntent lifecycle.
        public struct Hooks: Codable, Hashable, Sendable {
            /// Arguments passed in automations.
            public var inputs: Inputs?

            public init(
                inputs: Inputs? = nil
            ) {
                self.inputs = inputs
            }

            /// Arguments passed in automations.
            public struct Inputs: Codable, Hashable, Sendable {
                /// Tax arguments for automations.
                public var tax: Tax?

                public init(
                    tax: Tax? = nil
                ) {
                    self.tax = tax
                }

                /// Tax arguments for automations.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The TaxCalculation id.
                    public var calculation: String

                    public init(
                        calculation: String
                    ) {
                        self.calculation = calculation
                    }
                }
            }
        }

        public struct MandateData: Codable, Hashable, Sendable {
            /// This hash contains details about the customer acceptance of the Mandate.
            public var customerAcceptance: CustomerAcceptance

            public init(
                customerAcceptance: CustomerAcceptance
            ) {
                self.customerAcceptance = customerAcceptance
            }

            /// This hash contains details about the customer acceptance of the Mandate.
            public struct CustomerAcceptance: Codable, Hashable, Sendable {
                /// The time at which the customer accepted the Mandate.
                public var acceptedAt: Date?
                /// If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
                public var offline: Offline?
                /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
                public var online: Online?
                /// The type of customer acceptance information included with the Mandate.
                public var `type`: Type

                public init(
                    acceptedAt: Date? = nil,
                    offline: Offline? = nil,
                    online: Online? = nil,
                    `type`: Type
                ) {
                    self.acceptedAt = acceptedAt
                    self.offline = offline
                    self.online = online
                    self.`type` = `type`
                }

                public enum `Type`: String, Codable, Hashable, Sendable {
                    case offline
                    case online
                }

                /// If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
                public struct Offline: Codable, Hashable, Sendable {
                    public init() {}
                }

                /// If this is a Mandate accepted online, this hash contains details about the online acceptance.
                public struct Online: Codable, Hashable, Sendable {
                    /// The IP address from which the Mandate was accepted by the customer.
                    public var ipAddress: String
                    /// The user agent of the browser from which the Mandate was accepted by the customer.
                    public var userAgent: String

                    public init(
                        ipAddress: String,
                        userAgent: String
                    ) {
                        self.ipAddress = ipAddress
                        self.userAgent = userAgent
                    }
                }
            }
        }

        /// Set to `true` to indicate that the customer isn't in your checkout flow during this payment attempt and can't.
        public enum OffSession: Codable, Hashable, Sendable {
            case value(Bool)
            case oneOff
            case recurring

            public init(from decoder: any Decoder) throws {
                let container = try decoder.singleValueContainer()
                if let value = try? container.decode(Bool.self) {
                    self = .value(value)
                    return
                }
                switch try container.decode(String.self) {
                case "one_off": self = .oneOff
                case "recurring": self = .recurring
                case let other: throw DecodingError.dataCorruptedError(in: container, debugDescription: "unknown keyword \(other)")
                }
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                switch self {
                case .value(let value): try container.encode(value)
                case .oneOff: try container.encode("one_off")
                case .recurring: try container.encode("recurring")
                }
            }
        }

        /// Provides industry-specific information about the charge.
        public struct PaymentDetails: Codable, Hashable, Sendable {
            /// Car rental data for this PaymentIntent.
            public var carRentalData: Stripe.Clearable<[CarRentalData]>?
            /// A unique value to identify the customer.
            public var customerReference: String?
            /// Lodging data for this PaymentIntent.
            public var lodgingData: Stripe.Clearable<[LodgingData]>?
            /// A unique value assigned by the business to identify the transaction.
            public var orderReference: String?

            public init(
                carRentalData: Stripe.Clearable<[CarRentalData]>? = nil,
                customerReference: String? = nil,
                lodgingData: Stripe.Clearable<[LodgingData]>? = nil,
                orderReference: String? = nil
            ) {
                self.carRentalData = carRentalData
                self.customerReference = customerReference
                self.lodgingData = lodgingData
                self.orderReference = orderReference
            }

            public struct CarRentalData: Codable, Hashable, Sendable {
                /// Affiliate (such as travel agency) details for the rental.
                public var affiliate: Affiliate?
                /// Booking confirmation number for the car rental.
                public var bookingNumber: String?
                /// Name of the car rental company.
                public var carrierName: String?
                /// Customer service phone number for the car rental company.
                public var customerServicePhoneNumber: String?
                /// Number of days the car is being rented.
                public var daysRented: Int?
                /// Distance details for the rental.
                public var distance: Distance?
                /// List of drivers for the rental.
                public var drivers: [Drivers]?
                /// Drop-off location details.
                public var dropOff: DropOff
                /// Insurance details for the rental.
                public var insurances: [Insurances]?
                /// Indicates if the customer was a no-show.
                public var noShowIndicator: Bool?
                /// Pickup location details.
                public var pickup: Pickup
                /// Name of the person renting the vehicle.
                public var renterName: String?
                /// Total cost breakdown for the rental.
                public var total: Total
                /// Vehicle details for the rental.
                public var vehicle: Vehicle?

                public init(
                    affiliate: Affiliate? = nil,
                    bookingNumber: String? = nil,
                    carrierName: String? = nil,
                    customerServicePhoneNumber: String? = nil,
                    daysRented: Int? = nil,
                    distance: Distance? = nil,
                    drivers: [Drivers]? = nil,
                    dropOff: DropOff,
                    insurances: [Insurances]? = nil,
                    noShowIndicator: Bool? = nil,
                    pickup: Pickup,
                    renterName: String? = nil,
                    total: Total,
                    vehicle: Vehicle? = nil
                ) {
                    self.affiliate = affiliate
                    self.bookingNumber = bookingNumber
                    self.carrierName = carrierName
                    self.customerServicePhoneNumber = customerServicePhoneNumber
                    self.daysRented = daysRented
                    self.distance = distance
                    self.drivers = drivers
                    self.dropOff = dropOff
                    self.insurances = insurances
                    self.noShowIndicator = noShowIndicator
                    self.pickup = pickup
                    self.renterName = renterName
                    self.total = total
                    self.vehicle = vehicle
                }

                /// Affiliate (such as travel agency) details for the rental.
                public struct Affiliate: Codable, Hashable, Sendable {
                    /// Affiliate partner code.
                    public var code: String?
                    /// Name of affiliate partner.
                    public var name: String?

                    public init(
                        code: String? = nil,
                        name: String? = nil
                    ) {
                        self.code = code
                        self.name = name
                    }
                }

                /// Distance details for the rental.
                public struct Distance: Codable, Hashable, Sendable {
                    /// Distance traveled.
                    public var amount: Int
                    /// Unit of measurement for the distance traveled.
                    public var unit: Unit

                    public init(
                        amount: Int,
                        unit: Unit
                    ) {
                        self.amount = amount
                        self.unit = unit
                    }

                    public enum Unit: String, Codable, Hashable, Sendable {
                        case kilometers
                        case miles
                    }
                }

                public struct Drivers: Codable, Hashable, Sendable {
                    /// Driver's date of birth.
                    public var dateOfBirth: DateOfBirth?
                    /// Driver's identification number.
                    public var driverIdentificationNumber: String?
                    /// Driver's tax number.
                    public var driverTaxNumber: String?
                    /// Driver's full name.
                    public var name: String

                    public init(
                        dateOfBirth: DateOfBirth? = nil,
                        driverIdentificationNumber: String? = nil,
                        driverTaxNumber: String? = nil,
                        name: String
                    ) {
                        self.dateOfBirth = dateOfBirth
                        self.driverIdentificationNumber = driverIdentificationNumber
                        self.driverTaxNumber = driverTaxNumber
                        self.name = name
                    }

                    /// Driver's date of birth.
                    public struct DateOfBirth: Codable, Hashable, Sendable {
                        /// Day of birth (1-31).
                        public var day: Int
                        /// Month of birth (1-12).
                        public var month: Int
                        /// Year of birth (must be greater than 1900).
                        public var year: Int

                        public init(
                            day: Int,
                            month: Int,
                            year: Int
                        ) {
                            self.day = day
                            self.month = month
                            self.year = year
                        }
                    }
                }

                /// Drop-off location details.
                public struct DropOff: Codable, Hashable, Sendable {
                    /// Address of the rental location.
                    public var address: Address
                    /// Location name.
                    public var locationName: String?
                    /// Timestamp for the location.
                    public var time: Date

                    public init(
                        address: Address,
                        locationName: String? = nil,
                        time: Date
                    ) {
                        self.address = address
                        self.locationName = locationName
                        self.time = time
                    }

                    /// Address of the rental location.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                public struct Insurances: Codable, Hashable, Sendable {
                    /// Amount of the insurance coverage in cents.
                    public var amount: Int
                    /// Currency of the insurance amount.
                    public var currency: Stripe.Currency?
                    /// Name of the insurance company.
                    public var insuranceCompanyName: String?
                    /// Type of insurance coverage.
                    public var insuranceType: InsuranceType

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        insuranceCompanyName: String? = nil,
                        insuranceType: InsuranceType
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.insuranceCompanyName = insuranceCompanyName
                        self.insuranceType = insuranceType
                    }

                    public enum InsuranceType: String, Codable, Hashable, Sendable {
                        case liabilitySupplement = "liability_supplement"
                        case lossDamageWaiver = "loss_damage_waiver"
                        case other
                        case partialDamageWaiver = "partial_damage_waiver"
                        case personalAccident = "personal_accident"
                        case personalEffects = "personal_effects"
                    }
                }

                /// Pickup location details.
                public struct Pickup: Codable, Hashable, Sendable {
                    /// Address of the rental location.
                    public var address: Address
                    /// Location name.
                    public var locationName: String?
                    /// Timestamp for the location.
                    public var time: Date

                    public init(
                        address: Address,
                        locationName: String? = nil,
                        time: Date
                    ) {
                        self.address = address
                        self.locationName = locationName
                        self.time = time
                    }

                    /// Address of the rental location.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                /// Total cost breakdown for the rental.
                public struct Total: Codable, Hashable, Sendable {
                    /// Total amount in cents.
                    public var amount: Int
                    /// Currency of the amount.
                    public var currency: Stripe.Currency?
                    /// Discount details for the rental.
                    public var discounts: Discounts?
                    /// Additional charges for the rental.
                    public var extraCharges: [ExtraCharges]?
                    /// Rate per unit for the rental.
                    public var ratePerUnit: Int?
                    /// Unit of measurement for the rate.
                    public var rateUnit: RateUnit?
                    /// Tax breakdown for the rental.
                    public var tax: Tax?

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        discounts: Discounts? = nil,
                        extraCharges: [ExtraCharges]? = nil,
                        ratePerUnit: Int? = nil,
                        rateUnit: RateUnit? = nil,
                        tax: Tax? = nil
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.discounts = discounts
                        self.extraCharges = extraCharges
                        self.ratePerUnit = ratePerUnit
                        self.rateUnit = rateUnit
                        self.tax = tax
                    }

                    public enum RateUnit: String, Codable, Hashable, Sendable {
                        case days
                        case kilometers
                        case miles
                        case months
                        case weeks
                    }

                    /// Discount details for the rental.
                    public struct Discounts: Codable, Hashable, Sendable {
                        /// Corporate client discount code.
                        public var corporateClientCode: String?
                        /// Coupon code applied to the rental.
                        public var coupon: String?
                        /// Maximum number of free miles or kilometers included.
                        public var maximumFreeMilesOrKilometers: Int?

                        public init(
                            corporateClientCode: String? = nil,
                            coupon: String? = nil,
                            maximumFreeMilesOrKilometers: Int? = nil
                        ) {
                            self.corporateClientCode = corporateClientCode
                            self.coupon = coupon
                            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
                        }
                    }

                    public struct ExtraCharges: Codable, Hashable, Sendable {
                        /// Amount of the extra charge in cents.
                        public var amount: Int
                        /// Type of extra charge.
                        public var `type`: Type

                        public init(
                            amount: Int,
                            `type`: Type
                        ) {
                            self.amount = amount
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case extraMileage = "extra_mileage"
                            case gas
                            case gps
                            case lateCharge = "late_charge"
                            case oneWayDropOff = "one_way_drop_off"
                            case other
                            case parking
                            case phone
                            case regularMileage = "regular_mileage"
                            case towing
                        }
                    }

                    /// Tax breakdown for the rental.
                    public struct Tax: Codable, Hashable, Sendable {
                        /// Indicates if the transaction is tax exempt.
                        public var taxExemptIndicator: Bool?
                        /// Array of tax details.
                        public var taxItems: [TaxItems]?

                        public init(
                            taxExemptIndicator: Bool? = nil,
                            taxItems: [TaxItems]? = nil
                        ) {
                            self.taxExemptIndicator = taxExemptIndicator
                            self.taxItems = taxItems
                        }

                        public struct TaxItems: Codable, Hashable, Sendable {
                            /// Tax amount.
                            public var amount: Int?
                            /// Tax rate applied.
                            public var rate: Int?
                            /// Type of tax applied.
                            public var `type`: String?

                            public init(
                                amount: Int? = nil,
                                rate: Int? = nil,
                                `type`: String? = nil
                            ) {
                                self.amount = amount
                                self.rate = rate
                                self.`type` = `type`
                            }
                        }
                    }
                }

                /// Vehicle details for the rental.
                public struct Vehicle: Codable, Hashable, Sendable {
                    /// Make of the rental vehicle.
                    public var make: String?
                    /// Model of the rental vehicle.
                    public var model: String?
                    /// Odometer reading at the time of rental.
                    public var odometer: Int?
                    /// Type of the rental vehicle.
                    public var `type`: Type?
                    /// Class of the rental vehicle.
                    public var vehicleClass: VehicleClass?
                    /// Vehicle identification number (VIN).
                    public var vehicleIdentificationNumber: String?

                    public init(
                        make: String? = nil,
                        model: String? = nil,
                        odometer: Int? = nil,
                        `type`: Type? = nil,
                        vehicleClass: VehicleClass? = nil,
                        vehicleIdentificationNumber: String? = nil
                    ) {
                        self.make = make
                        self.model = model
                        self.odometer = odometer
                        self.`type` = `type`
                        self.vehicleClass = vehicleClass
                        self.vehicleIdentificationNumber = vehicleIdentificationNumber
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case cargoVan = "cargo_van"
                        case compact
                        case economy
                        case exotic
                        case exoticSuv = "exotic_suv"
                        case fifteenPassengerVan = "fifteen_passenger_van"
                        case fourWheelDrive = "four_wheel_drive"
                        case fullSize = "full_size"
                        case intermediate
                        case largeSuv = "large_suv"
                        case largeTruck = "large_truck"
                        case luxury
                        case mediumSuv = "medium_suv"
                        case midsize
                        case mini
                        case minivan
                        case miscellaneous
                        case moped
                        case movingVan = "moving_van"
                        case premium
                        case regular
                        case smallMediumTruck = "small_medium_truck"
                        case smallSuv = "small_suv"
                        case special
                        case standard
                        case stretch
                        case subcompact
                        case taxi
                        case twelveFootTruck = "twelve_foot_truck"
                        case twelvePassengerVan = "twelve_passenger_van"
                        case twentyFootTruck = "twenty_foot_truck"
                        case twentyFourFootTruck = "twenty_four_foot_truck"
                        case twentySixFootTruck = "twenty_six_foot_truck"
                        case unique
                    }

                    public enum VehicleClass: String, Codable, Hashable, Sendable {
                        case business
                        case economy
                        case firstClass = "first_class"
                        case premiumEconomy = "premium_economy"
                    }
                }
            }

            public struct LodgingData: Codable, Hashable, Sendable {
                /// Accommodation details for the lodging.
                public var accommodation: Accommodation?
                /// Affiliate details if applicable.
                public var affiliate: Affiliate?
                /// Booking confirmation number for the lodging.
                public var bookingNumber: String?
                /// Check-in date.
                public var checkinAt: Date
                /// Check-out date.
                public var checkoutAt: Date
                /// Customer service phone number for the lodging company.
                public var customerServicePhoneNumber: String?
                /// Whether the lodging is compliant with any hotel fire safety regulations.
                public var fireSafetyActComplianceIndicator: Bool?
                /// List of guests for the lodging.
                public var guests: [Guests]?
                /// Host details for the lodging.
                public var host: Host?
                /// List of insurances for the lodging.
                public var insurances: [Insurances]?
                /// Whether the renter is a no-show.
                public var noShowIndicator: Bool?
                /// Renter ID number for the lodging.
                public var renterIdNumber: String?
                /// Renter name for the lodging.
                public var renterName: String?
                /// Total details for the lodging.
                public var total: Total

                public init(
                    accommodation: Accommodation? = nil,
                    affiliate: Affiliate? = nil,
                    bookingNumber: String? = nil,
                    checkinAt: Date,
                    checkoutAt: Date,
                    customerServicePhoneNumber: String? = nil,
                    fireSafetyActComplianceIndicator: Bool? = nil,
                    guests: [Guests]? = nil,
                    host: Host? = nil,
                    insurances: [Insurances]? = nil,
                    noShowIndicator: Bool? = nil,
                    renterIdNumber: String? = nil,
                    renterName: String? = nil,
                    total: Total
                ) {
                    self.accommodation = accommodation
                    self.affiliate = affiliate
                    self.bookingNumber = bookingNumber
                    self.checkinAt = checkinAt
                    self.checkoutAt = checkoutAt
                    self.customerServicePhoneNumber = customerServicePhoneNumber
                    self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
                    self.guests = guests
                    self.host = host
                    self.insurances = insurances
                    self.noShowIndicator = noShowIndicator
                    self.renterIdNumber = renterIdNumber
                    self.renterName = renterName
                    self.total = total
                }

                /// Accommodation details for the lodging.
                public struct Accommodation: Codable, Hashable, Sendable {
                    /// Type of accommodation.
                    public var accommodationType: AccommodationType?
                    /// Bed type.
                    public var bedType: String?
                    /// Daily accommodation rate in cents.
                    public var dailyRateAmount: Int?
                    /// Number of nights.
                    public var nights: Int?
                    /// Number of rooms, cabanas, apartments, and so on.
                    public var numberOfRooms: Int?
                    /// Rate type.
                    public var rateType: String?
                    /// Whether smoking is allowed.
                    public var smokingIndicator: Bool?

                    public init(
                        accommodationType: AccommodationType? = nil,
                        bedType: String? = nil,
                        dailyRateAmount: Int? = nil,
                        nights: Int? = nil,
                        numberOfRooms: Int? = nil,
                        rateType: String? = nil,
                        smokingIndicator: Bool? = nil
                    ) {
                        self.accommodationType = accommodationType
                        self.bedType = bedType
                        self.dailyRateAmount = dailyRateAmount
                        self.nights = nights
                        self.numberOfRooms = numberOfRooms
                        self.rateType = rateType
                        self.smokingIndicator = smokingIndicator
                    }

                    public enum AccommodationType: String, Codable, Hashable, Sendable {
                        case apartment
                        case cabana
                        case house
                        case penthouse
                        case room
                        case standard
                        case suite
                        case villa
                    }
                }

                /// Affiliate details if applicable.
                public struct Affiliate: Codable, Hashable, Sendable {
                    /// Affiliate partner code.
                    public var code: String?
                    /// Affiliate partner name.
                    public var name: String?

                    public init(
                        code: String? = nil,
                        name: String? = nil
                    ) {
                        self.code = code
                        self.name = name
                    }
                }

                public struct Guests: Codable, Hashable, Sendable {
                    /// Guest's full name.
                    public var name: String

                    public init(
                        name: String
                    ) {
                        self.name = name
                    }
                }

                /// Host details for the lodging.
                public struct Host: Codable, Hashable, Sendable {
                    /// Address of the host.
                    public var address: Address?
                    /// Host's country of domicile.
                    public var countryOfDomicile: String?
                    /// Reference number for the host.
                    public var hostReference: String?
                    /// Type of host.
                    public var hostType: HostType?
                    /// Name of the lodging property or host.
                    public var name: String?
                    /// Total number of reservations for the host.
                    public var numberOfReservations: Int?
                    /// Property phone number.
                    public var propertyPhoneNumber: String?
                    /// Host's registration date.
                    public var registeredAt: Date?

                    public init(
                        address: Address? = nil,
                        countryOfDomicile: String? = nil,
                        hostReference: String? = nil,
                        hostType: HostType? = nil,
                        name: String? = nil,
                        numberOfReservations: Int? = nil,
                        propertyPhoneNumber: String? = nil,
                        registeredAt: Date? = nil
                    ) {
                        self.address = address
                        self.countryOfDomicile = countryOfDomicile
                        self.hostReference = hostReference
                        self.hostType = hostType
                        self.name = name
                        self.numberOfReservations = numberOfReservations
                        self.propertyPhoneNumber = propertyPhoneNumber
                        self.registeredAt = registeredAt
                    }

                    public enum HostType: String, Codable, Hashable, Sendable {
                        case hostel
                        case hotel
                        case owner
                        case rentalAgency = "rental_agency"
                    }

                    /// Address of the host.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                public struct Insurances: Codable, Hashable, Sendable {
                    /// Price of the insurance coverage in cents.
                    public var amount: Int
                    /// Currency of the insurance amount.
                    public var currency: Stripe.Currency?
                    /// Name of the insurance company.
                    public var insuranceCompanyName: String?
                    /// Type of insurance coverage.
                    public var insuranceType: InsuranceType

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        insuranceCompanyName: String? = nil,
                        insuranceType: InsuranceType
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.insuranceCompanyName = insuranceCompanyName
                        self.insuranceType = insuranceType
                    }

                    public enum InsuranceType: String, Codable, Hashable, Sendable {
                        case bankruptcy
                        case cancelation
                        case emergency
                        case medical
                    }
                }

                /// Total details for the lodging.
                public struct Total: Codable, Hashable, Sendable {
                    /// Total price of the lodging reservation in cents.
                    public var amount: Int
                    /// Cash advances in cents.
                    public var cashAdvances: Int?
                    /// Currency of the total amount.
                    public var currency: Stripe.Currency?
                    /// Discount details for the lodging.
                    public var discounts: Discounts?
                    /// Additional charges for the lodging.
                    public var extraCharges: [ExtraCharges]?
                    /// Prepaid amount in cents.
                    public var prepaidAmount: Int?
                    /// Tax breakdown for the lodging reservation.
                    public var tax: Tax?

                    public init(
                        amount: Int,
                        cashAdvances: Int? = nil,
                        currency: Stripe.Currency? = nil,
                        discounts: Discounts? = nil,
                        extraCharges: [ExtraCharges]? = nil,
                        prepaidAmount: Int? = nil,
                        tax: Tax? = nil
                    ) {
                        self.amount = amount
                        self.cashAdvances = cashAdvances
                        self.currency = currency
                        self.discounts = discounts
                        self.extraCharges = extraCharges
                        self.prepaidAmount = prepaidAmount
                        self.tax = tax
                    }

                    /// Discount details for the lodging.
                    public struct Discounts: Codable, Hashable, Sendable {
                        /// Corporate client discount code.
                        public var corporateClientCode: String?
                        /// Coupon code.
                        public var coupon: String?

                        public init(
                            corporateClientCode: String? = nil,
                            coupon: String? = nil
                        ) {
                            self.corporateClientCode = corporateClientCode
                            self.coupon = coupon
                        }
                    }

                    public struct ExtraCharges: Codable, Hashable, Sendable {
                        /// Amount of the extra charge in cents.
                        public var amount: Int?
                        /// Type of extra charge.
                        public var `type`: Type?

                        public init(
                            amount: Int? = nil,
                            `type`: Type? = nil
                        ) {
                            self.amount = amount
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case giftShop = "gift_shop"
                            case laundry
                            case miniBar = "mini_bar"
                            case other
                            case phone
                            case restaurant
                        }
                    }

                    /// Tax breakdown for the lodging reservation.
                    public struct Tax: Codable, Hashable, Sendable {
                        /// Indicates whether the transaction is tax exempt.
                        public var taxExemptIndicator: Bool?
                        /// Tax details.
                        public var taxItems: [TaxItems]?

                        public init(
                            taxExemptIndicator: Bool? = nil,
                            taxItems: [TaxItems]? = nil
                        ) {
                            self.taxExemptIndicator = taxExemptIndicator
                            self.taxItems = taxItems
                        }

                        public struct TaxItems: Codable, Hashable, Sendable {
                            /// Tax amount in cents.
                            public var amount: Int?
                            /// Tax rate.
                            public var rate: Int?
                            /// Type of tax applied.
                            public var `type`: String?

                            public init(
                                amount: Int? = nil,
                                rate: Int? = nil,
                                `type`: String? = nil
                            ) {
                                self.amount = amount
                                self.rate = rate
                                self.`type` = `type`
                            }
                        }
                    }
                }
            }
        }

        /// If provided, this hash will be used to create a PaymentMethod.
        public struct PaymentMethodData: Codable, Hashable, Sendable {
            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public var acssDebit: AcssDebit?
            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public var affirm: Affirm?
            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public var afterpayClearpay: AfterpayClearpay?
            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public var alipay: Alipay?
            /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
            public var allowRedisplay: AllowRedisplay?
            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public var alma: Alma?
            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public var amazonPay: AmazonPay?
            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public var auBecsDebit: AuBecsDebit?
            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public var bacsDebit: BacsDebit?
            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public var bancontact: Bancontact?
            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public var billie: Billie?
            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public var billingDetails: BillingDetails?
            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public var boleto: Boleto?
            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public var cashapp: Cashapp?
            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public var crypto: Crypto?
            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public var customerBalance: CustomerBalance?
            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public var eps: Eps?
            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public var fpx: Fpx?
            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public var giropay: Giropay?
            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public var grabpay: Grabpay?
            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public var ideal: Ideal?
            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public var interacPresent: InteracPresent?
            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public var kakaoPay: KakaoPay?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public var klarna: Klarna?
            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public var konbini: Konbini?
            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public var krCard: KrCard?
            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public var link: Link?
            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public var mbWay: MbWay?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public var mobilepay: Mobilepay?
            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public var multibanco: Multibanco?
            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public var naverPay: NaverPay?
            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public var nzBankAccount: NzBankAccount?
            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public var oxxo: Oxxo?
            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public var p24: P24?
            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public var payByBank: PayByBank?
            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public var payco: Payco?
            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public var paynow: Paynow?
            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public var paypal: Paypal?
            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public var paypay: Paypay?
            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public var payto: Payto?
            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public var pix: Pix?
            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public var promptpay: Promptpay?
            /// Options to configure Radar.
            public var radarOptions: RadarOptions?
            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public var revolutPay: RevolutPay?
            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public var samsungPay: SamsungPay?
            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public var satispay: Satispay?
            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public var scalapay: Scalapay?
            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public var sepaDebit: SepaDebit?
            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public var sequra: Sequra?
            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public var sofort: Sofort?
            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public var sunbit: Sunbit?
            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public var swish: Swish?
            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public var twint: Twint?
            /// The type of the PaymentMethod.
            public var `type`: Type
            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public var upi: Upi?
            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?
            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public var wechatPay: WechatPay?
            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public var zip: Zip?

            public init(
                acssDebit: AcssDebit? = nil,
                affirm: Affirm? = nil,
                afterpayClearpay: AfterpayClearpay? = nil,
                alipay: Alipay? = nil,
                allowRedisplay: AllowRedisplay? = nil,
                alma: Alma? = nil,
                amazonPay: AmazonPay? = nil,
                auBecsDebit: AuBecsDebit? = nil,
                bacsDebit: BacsDebit? = nil,
                bancontact: Bancontact? = nil,
                billie: Billie? = nil,
                billingDetails: BillingDetails? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                boleto: Boleto? = nil,
                cashapp: Cashapp? = nil,
                crypto: Crypto? = nil,
                customerBalance: CustomerBalance? = nil,
                eps: Eps? = nil,
                fpx: Fpx? = nil,
                giropay: Giropay? = nil,
                grabpay: Grabpay? = nil,
                ideal: Ideal? = nil,
                interacPresent: InteracPresent? = nil,
                kakaoPay: KakaoPay? = nil,
                klarna: Klarna? = nil,
                konbini: Konbini? = nil,
                krCard: KrCard? = nil,
                link: Link? = nil,
                mbWay: MbWay? = nil,
                metadata: [String: String]? = nil,
                mobilepay: Mobilepay? = nil,
                multibanco: Multibanco? = nil,
                naverPay: NaverPay? = nil,
                nzBankAccount: NzBankAccount? = nil,
                oxxo: Oxxo? = nil,
                p24: P24? = nil,
                payByBank: PayByBank? = nil,
                payco: Payco? = nil,
                paynow: Paynow? = nil,
                paypal: Paypal? = nil,
                paypay: Paypay? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                promptpay: Promptpay? = nil,
                radarOptions: RadarOptions? = nil,
                revolutPay: RevolutPay? = nil,
                samsungPay: SamsungPay? = nil,
                satispay: Satispay? = nil,
                scalapay: Scalapay? = nil,
                sepaDebit: SepaDebit? = nil,
                sequra: Sequra? = nil,
                sofort: Sofort? = nil,
                sunbit: Sunbit? = nil,
                swish: Swish? = nil,
                twint: Twint? = nil,
                `type`: Type,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil,
                wechatPay: WechatPay? = nil,
                zip: Zip? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.allowRedisplay = allowRedisplay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.billingDetails = billingDetails
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.metadata = metadata
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.radarOptions = radarOptions
                self.revolutPay = revolutPay
                self.samsungPay = samsungPay
                self.satispay = satispay
                self.scalapay = scalapay
                self.sepaDebit = sepaDebit
                self.sequra = sequra
                self.sofort = sofort
                self.sunbit = sunbit
                self.swish = swish
                self.twint = twint
                self.`type` = `type`
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case acssDebit = "acss_debit"
                case affirm
                case afterpayClearpay = "afterpay_clearpay"
                case alipay
                case alma
                case amazonPay = "amazon_pay"
                case auBecsDebit = "au_becs_debit"
                case bacsDebit = "bacs_debit"
                case bancontact
                case billie
                case bizum
                case blik
                case boleto
                case cashapp
                case crypto
                case customerBalance = "customer_balance"
                case eps
                case fpx
                case giropay
                case grabpay
                case ideal
                case kakaoPay = "kakao_pay"
                case klarna
                case konbini
                case krCard = "kr_card"
                case link
                case mbWay = "mb_way"
                case mobilepay
                case multibanco
                case naverPay = "naver_pay"
                case nzBankAccount = "nz_bank_account"
                case oxxo
                case p24
                case payByBank = "pay_by_bank"
                case payco
                case paynow
                case paypal
                case paypay
                case payto
                case pix
                case promptpay
                case revolutPay = "revolut_pay"
                case samsungPay = "samsung_pay"
                case satispay
                case scalapay
                case sepaDebit = "sepa_debit"
                case sequra
                case sofort
                case sunbit
                case swish
                case twint
                case upi
                case usBankAccount = "us_bank_account"
                case wechatPay = "wechat_pay"
                case zip
            }

            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Customer's bank account number.
                public var accountNumber: String
                /// Institution number of the customer's bank.
                public var institutionNumber: String
                /// Transit number of the customer's bank.
                public var transitNumber: String

                public init(
                    accountNumber: String,
                    institutionNumber: String,
                    transitNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.institutionNumber = institutionNumber
                    self.transitNumber = transitNumber
                }
            }

            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public struct Affirm: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public struct Alipay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public struct Alma: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String

                public init(
                    accountNumber: String,
                    bsbNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                }
            }

            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Account number of the bank account that the funds will be debited from.
                public var accountNumber: String?
                /// Sort code of the bank account.
                public var sortCode: String?

                public init(
                    accountNumber: String? = nil,
                    sortCode: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.sortCode = sortCode
                }
            }

            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public struct Bancontact: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public struct Billie: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public struct BillingDetails: Codable, Hashable, Sendable {
                /// Billing address.
                public var address: Stripe.Clearable<Address>?
                /// Email address.
                public var email: String?
                /// Full name.
                public var name: String?
                /// Billing phone number (including extension).
                public var phone: String?
                /// Taxpayer identification number.
                public var taxId: String?

                public init(
                    address: Stripe.Clearable<Address>? = nil,
                    email: String? = nil,
                    name: String? = nil,
                    phone: String? = nil,
                    taxId: String? = nil
                ) {
                    self.address = address
                    self.email = email
                    self.name = name
                    self.phone = phone
                    self.taxId = taxId
                }

                public struct Address: Codable, Hashable, Sendable {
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

            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public struct Boleto: Codable, Hashable, Sendable {
                /// The tax ID of the customer (CPF for individual consumers or CNPJ for businesses consumers).
                public var taxId: String

                public init(
                    taxId: String
                ) {
                    self.taxId = taxId
                }
            }

            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public struct Cashapp: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public struct Crypto: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public struct CustomerBalance: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public struct Eps: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case arzteUndApothekerBank = "arzte_und_apotheker_bank"
                    case austrianAnadiBankAg = "austrian_anadi_bank_ag"
                    case bankAustria = "bank_austria"
                    case bankhausCarlSpangler = "bankhaus_carl_spangler"
                    case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
                    case bawagPskAg = "bawag_psk_ag"
                    case bksBankAg = "bks_bank_ag"
                    case brullKallmusBankAg = "brull_kallmus_bank_ag"
                    case btvVierLanderBank = "btv_vier_lander_bank"
                    case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
                    case deutscheBankAg = "deutsche_bank_ag"
                    case dolomitenbank
                    case easybankAg = "easybank_ag"
                    case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
                    case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
                    case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
                    case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
                    case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
                    case hypoTirolBankAg = "hypo_tirol_bank_ag"
                    case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
                    case marchfelderBank = "marchfelder_bank"
                    case oberbankAg = "oberbank_ag"
                    case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
                    case schoellerbankAg = "schoellerbank_ag"
                    case spardaBankWien = "sparda_bank_wien"
                    case volksbankGruppe = "volksbank_gruppe"
                    case volkskreditbankAg = "volkskreditbank_ag"
                    case vrBankBraunau = "vr_bank_braunau"
                }
            }

            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public struct Fpx: Codable, Hashable, Sendable {
                /// Account holder type for FPX transaction.
                public var accountHolderType: AccountHolderType?
                /// The customer's bank.
                public var bank: Bank

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    bank: Bank
                ) {
                    self.accountHolderType = accountHolderType
                    self.bank = bank
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case affinBank = "affin_bank"
                    case agrobank
                    case allianceBank = "alliance_bank"
                    case ambank
                    case bankIslam = "bank_islam"
                    case bankMuamalat = "bank_muamalat"
                    case bankOfChina = "bank_of_china"
                    case bankRakyat = "bank_rakyat"
                    case bnpParibas = "bnp_paribas"
                    case bsn
                    case cimb
                    case citibank
                    case deutscheBank = "deutsche_bank"
                    case hongLeongBank = "hong_leong_bank"
                    case hsbc
                    case kfh
                    case maybank2e
                    case maybank2u
                    case mbsbBank = "mbsb_bank"
                    case ocbc
                    case pbEnterprise = "pb_enterprise"
                    case publicBank = "public_bank"
                    case rhb
                    case standardChartered = "standard_chartered"
                    case uob
                }
            }

            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public struct Giropay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public struct Grabpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public struct Ideal: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case abnAmro = "abn_amro"
                    case adyen
                    case asnBank = "asn_bank"
                    case bunq
                    case buut
                    case finom
                    case handelsbanken
                    case ing
                    case knab
                    case mollie
                    case moneyou
                    case n26
                    case nn
                    case rabobank
                    case regiobank
                    case revolut
                    case snsBank = "sns_bank"
                    case triodosBank = "triodos_bank"
                    case vanLanschot = "van_lanschot"
                    case yoursafe
                }
            }

            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public struct KakaoPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public struct Klarna: Codable, Hashable, Sendable {
                /// Customer's date of birth.
                public var dob: Dob?

                public init(
                    dob: Dob? = nil
                ) {
                    self.dob = dob
                }

                /// Customer's date of birth.
                public struct Dob: Codable, Hashable, Sendable {
                    /// The day of birth, between 1 and 31.
                    public var day: Int
                    /// The month of birth, between 1 and 12.
                    public var month: Int
                    /// The four-digit year of birth.
                    public var year: Int

                    public init(
                        day: Int,
                        month: Int,
                        year: Int
                    ) {
                        self.day = day
                        self.month = month
                        self.year = year
                    }
                }
            }

            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public struct Konbini: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public struct KrCard: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public struct Link: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public struct MbWay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public struct Mobilepay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public struct Multibanco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public struct NaverPay: Codable, Hashable, Sendable {
                /// Whether to use Naver Pay points or a card to fund this transaction.
                public var funding: Funding?

                public init(
                    funding: Funding? = nil
                ) {
                    self.funding = funding
                }

                public enum Funding: String, Codable, Hashable, Sendable {
                    case card
                    case points
                }
            }

            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// The name on the bank account.
                public var accountHolderName: String?
                /// The account number for the bank account.
                public var accountNumber: String
                /// The numeric code for the bank account's bank.
                public var bankCode: String
                /// The numeric code for the bank account's bank branch.
                public var branchCode: String
                public var reference: String?
                /// The suffix of the bank account number.
                public var suffix: String

                public init(
                    accountHolderName: String? = nil,
                    accountNumber: String,
                    bankCode: String,
                    branchCode: String,
                    reference: String? = nil,
                    suffix: String
                ) {
                    self.accountHolderName = accountHolderName
                    self.accountNumber = accountNumber
                    self.bankCode = bankCode
                    self.branchCode = branchCode
                    self.reference = reference
                    self.suffix = suffix
                }
            }

            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public struct Oxxo: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public struct P24: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case aliorBank = "alior_bank"
                    case bankMillennium = "bank_millennium"
                    case bankNowyBfgSa = "bank_nowy_bfg_sa"
                    case bankPekaoSa = "bank_pekao_sa"
                    case bankiSpbdzielcze = "banki_spbdzielcze"
                    case blik
                    case bnpParibas = "bnp_paribas"
                    case boz
                    case citiHandlowy = "citi_handlowy"
                    case creditAgricole = "credit_agricole"
                    case envelobank
                    case etransferPocztowy24 = "etransfer_pocztowy24"
                    case getinBank = "getin_bank"
                    case ideabank
                    case ing
                    case inteligo
                    case mbankMtransfer = "mbank_mtransfer"
                    case nestPrzelew = "nest_przelew"
                    case noblePay = "noble_pay"
                    case pbacZIpko = "pbac_z_ipko"
                    case plusBank = "plus_bank"
                    case santanderPrzelew24 = "santander_przelew24"
                    case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
                    case toyotaBank = "toyota_bank"
                    case velobank
                    case volkswagenBank = "volkswagen_bank"
                }
            }

            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public struct Payco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public struct Paynow: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public struct Paypal: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public struct Payto: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String?
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String?
                /// The PayID alias for the bank account.
                public var payId: String?

                public init(
                    accountNumber: String? = nil,
                    bsbNumber: String? = nil,
                    payId: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                    self.payId = payId
                }
            }

            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public struct Pix: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public struct Promptpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Options to configure Radar.
            public struct RadarOptions: Codable, Hashable, Sendable {
                /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
                public var session: String?

                public init(
                    session: String? = nil
                ) {
                    self.session = session
                }
            }

            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public struct RevolutPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public struct SamsungPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public struct Satispay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public struct Scalapay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// IBAN of the bank account.
                public var iban: String

                public init(
                    iban: String
                ) {
                    self.iban = iban
                }
            }

            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public struct Sequra: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public struct Sofort: Codable, Hashable, Sendable {
                /// Two-letter ISO code representing the country the bank account is located in.
                public var country: Country

                public init(
                    country: Country
                ) {
                    self.country = country
                }

                public enum Country: String, Codable, Hashable, Sendable {
                    case AT
                    case BE
                    case DE
                    case ES
                    case IT
                    case NL
                }
            }

            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public struct Sunbit: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public struct Swish: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public struct Twint: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
                }

                /// Configuration options for setting up an eMandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments.
                    public var amount: Int?
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType?
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?

                    public init(
                        amount: Int? = nil,
                        amountType: AmountType? = nil,
                        description: String? = nil,
                        endDate: Date? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }
                }
            }

            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Account holder type: individual or company.
                public var accountHolderType: AccountHolderType?
                /// Account number of the bank account.
                public var accountNumber: String?
                /// Account type: checkings or savings.
                public var accountType: AccountType?
                /// The ID of a Financial Connections Account to use as a payment method.
                public var financialConnectionsAccount: String?
                /// Routing number of the bank account.
                public var routingNumber: String?

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    accountNumber: String? = nil,
                    accountType: AccountType? = nil,
                    financialConnectionsAccount: String? = nil,
                    routingNumber: String? = nil
                ) {
                    self.accountHolderType = accountHolderType
                    self.accountNumber = accountNumber
                    self.accountType = accountType
                    self.financialConnectionsAccount = financialConnectionsAccount
                    self.routingNumber = routingNumber
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum AccountType: String, Codable, Hashable, Sendable {
                    case checking
                    case savings
                }
            }

            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public struct WechatPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public struct Zip: Codable, Hashable, Sendable {
                public init() {}
            }
        }

        /// Payment method-specific configuration for this PaymentIntent.
        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// If this is a `acss_debit` PaymentMethod, this sub-hash contains details about the ACSS Debit payment method options.
            public var acssDebit: Stripe.Clearable<AcssDebit>?
            /// If this is an `affirm` PaymentMethod, this sub-hash contains details about the Affirm payment method options.
            public var affirm: Stripe.Clearable<Affirm>?
            /// If this is a `afterpay_clearpay` PaymentMethod, this sub-hash contains details about the Afterpay Clearpay payment.
            public var afterpayClearpay: Stripe.Clearable<AfterpayClearpay>?
            /// If this is a `alipay` PaymentMethod, this sub-hash contains details about the Alipay payment method options.
            public var alipay: Stripe.Clearable<Alipay>?
            /// If this is a `alma` PaymentMethod, this sub-hash contains details about the Alma payment method options.
            public var alma: Stripe.Clearable<Alma>?
            /// If this is a `amazon_pay` PaymentMethod, this sub-hash contains details about the Amazon Pay payment method options.
            public var amazonPay: Stripe.Clearable<AmazonPay>?
            /// If this is a `au_becs_debit` PaymentMethod, this sub-hash contains details about the AU BECS Direct Debit payment.
            public var auBecsDebit: Stripe.Clearable<AuBecsDebit>?
            /// If this is a `bacs_debit` PaymentMethod, this sub-hash contains details about the BACS Debit payment method options.
            public var bacsDebit: Stripe.Clearable<BacsDebit>?
            /// If this is a `bancontact` PaymentMethod, this sub-hash contains details about the Bancontact payment method options.
            public var bancontact: Stripe.Clearable<Bancontact>?
            /// If this is a `billie` PaymentMethod, this sub-hash contains details about the Billie payment method options.
            public var billie: Stripe.Clearable<Billie>?
            /// If this is a `bizum` PaymentMethod, this sub-hash contains details about the Bizum payment method options.
            public var bizum: Stripe.Clearable<Bizum>?
            /// If this is a `blik` PaymentMethod, this sub-hash contains details about the BLIK payment method options.
            public var blik: Stripe.Clearable<Blik>?
            /// If this is a `boleto` PaymentMethod, this sub-hash contains details about the Boleto payment method options.
            public var boleto: Stripe.Clearable<Boleto>?
            /// Configuration for any card payments attempted on this PaymentIntent.
            public var card: Stripe.Clearable<Card>?
            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the Card Present payment method.
            public var cardPresent: Stripe.Clearable<CardPresent>?
            /// If this is a `cashapp` PaymentMethod, this sub-hash contains details about the Cash App Pay payment method options.
            public var cashapp: Stripe.Clearable<Cashapp>?
            /// If this is a `crypto` PaymentMethod, this sub-hash contains details about the Crypto payment method options.
            public var crypto: Stripe.Clearable<Crypto>?
            /// If this is a `customer balance` PaymentMethod, this sub-hash contains details about the customer balance payment.
            public var customerBalance: Stripe.Clearable<CustomerBalance>?
            /// If this is a `eps` PaymentMethod, this sub-hash contains details about the EPS payment method options.
            public var eps: Stripe.Clearable<Eps>?
            /// If this is a `fpx` PaymentMethod, this sub-hash contains details about the FPX payment method options.
            public var fpx: Stripe.Clearable<Fpx>?
            /// If this is a `giropay` PaymentMethod, this sub-hash contains details about the Giropay payment method options.
            public var giropay: Stripe.Clearable<Giropay>?
            /// If this is a `grabpay` PaymentMethod, this sub-hash contains details about the Grabpay payment method options.
            public var grabpay: Stripe.Clearable<Grabpay>?
            /// If this is a `ideal` PaymentMethod, this sub-hash contains details about the Ideal payment method options.
            public var ideal: Stripe.Clearable<Ideal>?
            /// If this is a `interac_present` PaymentMethod, this sub-hash contains details about the Card Present payment method.
            public var interacPresent: Stripe.Clearable<InteracPresent>?
            /// If this is a `kakao_pay` PaymentMethod, this sub-hash contains details about the Kakao Pay payment method options.
            public var kakaoPay: Stripe.Clearable<KakaoPay>?
            /// If this is a `klarna` PaymentMethod, this sub-hash contains details about the Klarna payment method options.
            public var klarna: Stripe.Clearable<Klarna>?
            /// If this is a `konbini` PaymentMethod, this sub-hash contains details about the Konbini payment method options.
            public var konbini: Stripe.Clearable<Konbini>?
            /// If this is a `kr_card` PaymentMethod, this sub-hash contains details about the KR Card payment method options.
            public var krCard: Stripe.Clearable<KrCard>?
            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public var link: Stripe.Clearable<Link>?
            /// If this is a `mb_way` PaymentMethod, this sub-hash contains details about the MB WAY payment method options.
            public var mbWay: Stripe.Clearable<MbWay>?
            /// If this is a `MobilePay` PaymentMethod, this sub-hash contains details about the MobilePay payment method options.
            public var mobilepay: Stripe.Clearable<Mobilepay>?
            /// If this is a `multibanco` PaymentMethod, this sub-hash contains details about the Multibanco payment method options.
            public var multibanco: Stripe.Clearable<Multibanco>?
            /// If this is a `naver_pay` PaymentMethod, this sub-hash contains details about the Naver Pay payment method options.
            public var naverPay: Stripe.Clearable<NaverPay>?
            /// If this is a `nz_bank_account` PaymentMethod, this sub-hash contains details about the NZ BECS Direct Debit payment.
            public var nzBankAccount: Stripe.Clearable<NzBankAccount>?
            /// If this is a `oxxo` PaymentMethod, this sub-hash contains details about the OXXO payment method options.
            public var oxxo: Stripe.Clearable<Oxxo>?
            /// If this is a `p24` PaymentMethod, this sub-hash contains details about the Przelewy24 payment method options.
            public var p24: Stripe.Clearable<P24>?
            /// If this is a `pay_by_bank` PaymentMethod, this sub-hash contains details about the PayByBank payment method options.
            public var payByBank: Stripe.Clearable<PayByBank>?
            /// If this is a `payco` PaymentMethod, this sub-hash contains details about the PAYCO payment method options.
            public var payco: Stripe.Clearable<Payco>?
            /// If this is a `paynow` PaymentMethod, this sub-hash contains details about the PayNow payment method options.
            public var paynow: Stripe.Clearable<Paynow>?
            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public var paypal: Stripe.Clearable<Paypal>?
            /// If this is a `paypay` PaymentMethod, this sub-hash contains details about the PayPay payment method options.
            public var paypay: Stripe.Clearable<Paypay>?
            /// If this is a `payto` PaymentMethod, this sub-hash contains details about the PayTo payment method options.
            public var payto: Stripe.Clearable<Payto>?
            /// If this is a `pix` PaymentMethod, this sub-hash contains details about the Pix payment method options.
            public var pix: Stripe.Clearable<Pix>?
            /// If this is a `promptpay` PaymentMethod, this sub-hash contains details about the PromptPay payment method options.
            public var promptpay: Stripe.Clearable<Promptpay>?
            /// If this is a `revolut_pay` PaymentMethod, this sub-hash contains details about the Revolut Pay payment method options.
            public var revolutPay: Stripe.Clearable<RevolutPay>?
            /// If this is a `samsung_pay` PaymentMethod, this sub-hash contains details about the Samsung Pay payment method options.
            public var samsungPay: Stripe.Clearable<SamsungPay>?
            /// If this is a `satispay` PaymentMethod, this sub-hash contains details about the Satispay payment method options.
            public var satispay: Stripe.Clearable<Satispay>?
            /// If this is a `scalapay` PaymentMethod, this sub-hash contains details about the ScalaPay payment method options.
            public var scalapay: Stripe.Clearable<Scalapay>?
            /// If this is a `sepa_debit` PaymentIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public var sepaDebit: Stripe.Clearable<SepaDebit>?
            /// If this is a `sequra` PaymentMethod, this sub-hash contains details about the SeQura payment method options.
            public var sequra: Stripe.Clearable<Sequra>?
            /// If this is a `sofort` PaymentMethod, this sub-hash contains details about the SOFORT payment method options.
            public var sofort: Stripe.Clearable<Sofort>?
            /// If this is a `sunbit` PaymentMethod, this sub-hash contains details about the Sunbit payment method options.
            public var sunbit: Stripe.Clearable<Sunbit>?
            /// If this is a `Swish` PaymentMethod, this sub-hash contains details about the Swish payment method options.
            public var swish: Stripe.Clearable<Swish>?
            /// If this is a `twint` PaymentMethod, this sub-hash contains details about the TWINT payment method options.
            public var twint: Stripe.Clearable<Twint>?
            /// If this is a `upi` PaymentIntent, this sub-hash contains details about the UPI payment method options.
            public var upi: Stripe.Clearable<Upi>?
            /// If this is a `us_bank_account` PaymentMethod, this sub-hash contains details about the US bank account payment method.
            public var usBankAccount: Stripe.Clearable<UsBankAccount>?
            /// If this is a `wechat_pay` PaymentMethod, this sub-hash contains details about the WeChat Pay payment method options.
            public var wechatPay: Stripe.Clearable<WechatPay>?
            /// If this is a `zip` PaymentMethod, this sub-hash contains details about the Zip payment method options.
            public var zip: Stripe.Clearable<Zip>?

            public init(
                acssDebit: Stripe.Clearable<AcssDebit>? = nil,
                affirm: Stripe.Clearable<Affirm>? = nil,
                afterpayClearpay: Stripe.Clearable<AfterpayClearpay>? = nil,
                alipay: Stripe.Clearable<Alipay>? = nil,
                alma: Stripe.Clearable<Alma>? = nil,
                amazonPay: Stripe.Clearable<AmazonPay>? = nil,
                auBecsDebit: Stripe.Clearable<AuBecsDebit>? = nil,
                bacsDebit: Stripe.Clearable<BacsDebit>? = nil,
                bancontact: Stripe.Clearable<Bancontact>? = nil,
                billie: Stripe.Clearable<Billie>? = nil,
                bizum: Stripe.Clearable<Bizum>? = nil,
                blik: Stripe.Clearable<Blik>? = nil,
                boleto: Stripe.Clearable<Boleto>? = nil,
                card: Stripe.Clearable<Card>? = nil,
                cardPresent: Stripe.Clearable<CardPresent>? = nil,
                cashapp: Stripe.Clearable<Cashapp>? = nil,
                crypto: Stripe.Clearable<Crypto>? = nil,
                customerBalance: Stripe.Clearable<CustomerBalance>? = nil,
                eps: Stripe.Clearable<Eps>? = nil,
                fpx: Stripe.Clearable<Fpx>? = nil,
                giropay: Stripe.Clearable<Giropay>? = nil,
                grabpay: Stripe.Clearable<Grabpay>? = nil,
                ideal: Stripe.Clearable<Ideal>? = nil,
                interacPresent: Stripe.Clearable<InteracPresent>? = nil,
                kakaoPay: Stripe.Clearable<KakaoPay>? = nil,
                klarna: Stripe.Clearable<Klarna>? = nil,
                konbini: Stripe.Clearable<Konbini>? = nil,
                krCard: Stripe.Clearable<KrCard>? = nil,
                link: Stripe.Clearable<Link>? = nil,
                mbWay: Stripe.Clearable<MbWay>? = nil,
                mobilepay: Stripe.Clearable<Mobilepay>? = nil,
                multibanco: Stripe.Clearable<Multibanco>? = nil,
                naverPay: Stripe.Clearable<NaverPay>? = nil,
                nzBankAccount: Stripe.Clearable<NzBankAccount>? = nil,
                oxxo: Stripe.Clearable<Oxxo>? = nil,
                p24: Stripe.Clearable<P24>? = nil,
                payByBank: Stripe.Clearable<PayByBank>? = nil,
                payco: Stripe.Clearable<Payco>? = nil,
                paynow: Stripe.Clearable<Paynow>? = nil,
                paypal: Stripe.Clearable<Paypal>? = nil,
                paypay: Stripe.Clearable<Paypay>? = nil,
                payto: Stripe.Clearable<Payto>? = nil,
                pix: Stripe.Clearable<Pix>? = nil,
                promptpay: Stripe.Clearable<Promptpay>? = nil,
                revolutPay: Stripe.Clearable<RevolutPay>? = nil,
                samsungPay: Stripe.Clearable<SamsungPay>? = nil,
                satispay: Stripe.Clearable<Satispay>? = nil,
                scalapay: Stripe.Clearable<Scalapay>? = nil,
                sepaDebit: Stripe.Clearable<SepaDebit>? = nil,
                sequra: Stripe.Clearable<Sequra>? = nil,
                sofort: Stripe.Clearable<Sofort>? = nil,
                sunbit: Stripe.Clearable<Sunbit>? = nil,
                swish: Stripe.Clearable<Swish>? = nil,
                twint: Stripe.Clearable<Twint>? = nil,
                upi: Stripe.Clearable<Upi>? = nil,
                usBankAccount: Stripe.Clearable<UsBankAccount>? = nil,
                wechatPay: Stripe.Clearable<WechatPay>? = nil,
                zip: Stripe.Clearable<Zip>? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.card = card
                self.cardPresent = cardPresent
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.revolutPay = revolutPay
                self.samsungPay = samsungPay
                self.satispay = satispay
                self.scalapay = scalapay
                self.sepaDebit = sepaDebit
                self.sequra = sequra
                self.sofort = sofort
                self.sunbit = sunbit
                self.swish = swish
                self.twint = twint
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                    self.verificationMethod = verificationMethod
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                    case microdeposits
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// A URL for custom mandate text to render during confirmation step.
                    public var customMandateUrl: String?
                    /// Description of the mandate interval.
                    public var intervalDescription: String?
                    /// Payment schedule for the mandate.
                    public var paymentSchedule: PaymentSchedule?
                    /// Transaction type of the mandate.
                    public var transactionType: TransactionType?

                    public init(
                        customMandateUrl: String? = nil,
                        intervalDescription: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        transactionType: TransactionType? = nil
                    ) {
                        self.customMandateUrl = customMandateUrl
                        self.intervalDescription = intervalDescription
                        self.paymentSchedule = paymentSchedule
                        self.transactionType = transactionType
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case combined
                        case interval
                        case sporadic
                    }

                    public enum TransactionType: String, Codable, Hashable, Sendable {
                        case business
                        case personal
                    }
                }
            }

            public struct Affirm: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Preferred language of the Affirm authorization page that the customer is redirected to.
                public var preferredLocale: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    preferredLocale: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.preferredLocale = preferredLocale
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// An internal identifier or reference that this payment corresponds to.
                public var reference: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    reference: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.reference = reference
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Alipay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Alma: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?

                public init(
                    captureMethod: CaptureMethod? = nil
                ) {
                    self.captureMethod = captureMethod
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct AmazonPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Prefix used to generate the Mandate reference.
                    public var referencePrefix: String?

                    public init(
                        referencePrefix: String? = nil
                    ) {
                        self.referencePrefix = referencePrefix
                    }
                }
            }

            public struct Bancontact: Codable, Hashable, Sendable {
                /// Preferred language of the Bancontact authorization page that the customer is redirected to.
                public var preferredLanguage: PreferredLanguage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    preferredLanguage: PreferredLanguage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.preferredLanguage = preferredLanguage
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum PreferredLanguage: String, Codable, Hashable, Sendable {
                    case de
                    case en
                    case fr
                    case nl
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Billie: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Registration details about the buyer's organization.
                public var companyDetails: Stripe.Clearable<CompanyDetails>?
                /// An identifier or reference that this payment corresponds to.
                public var reference: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    companyDetails: Stripe.Clearable<CompanyDetails>? = nil,
                    reference: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.companyDetails = companyDetails
                    self.reference = reference
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public struct CompanyDetails: Codable, Hashable, Sendable {
                    /// The address the company or entity is registered with.
                    public var registeredAddress: Stripe.Clearable<RegisteredAddress>?
                    /// Company or entity name.
                    public var registeredName: String?
                    /// The official registration number for the given registration type.
                    public var registrationNumber: String?
                    /// Type of registration the company or entity holds in their registered country.
                    public var registrationType: RegistrationType?
                    /// VAT id number.
                    public var vat: String?

                    public init(
                        registeredAddress: Stripe.Clearable<RegisteredAddress>? = nil,
                        registeredName: String? = nil,
                        registrationNumber: String? = nil,
                        registrationType: RegistrationType? = nil,
                        vat: String? = nil
                    ) {
                        self.registeredAddress = registeredAddress
                        self.registeredName = registeredName
                        self.registrationNumber = registrationNumber
                        self.registrationType = registrationType
                        self.vat = vat
                    }

                    public enum RegistrationType: String, Codable, Hashable, Sendable {
                        case value = ""
                        case chEin = "ch_ein"
                        case deHrb = "de_hrb"
                        case dkCvr = "dk_cvr"
                        case esCif = "es_cif"
                        case fiTunnus = "fi_tunnus"
                        case frSiren = "fr_siren"
                        case frSiret = "fr_siret"
                        case itRea = "it_rea"
                        case nlKvk = "nl_kvk"
                        case noOrgNumber = "no_org_number"
                        case noPno = "no_pno"
                        case seOrgNumber = "se_org_number"
                        case sePno = "se_pno"
                        case ukCrn = "uk_crn"
                    }

                    public struct RegisteredAddress: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String?
                        /// Two-letter country code.
                        public var country: String?
                        /// Address line 1 (e.g., street, PO Box, or company name).
                        public var line1: String?
                        /// Address line 2 (e.g., apartment, suite, unit, or building).
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String?
                        /// State, county, province, or region.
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

            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Blik: Codable, Hashable, Sendable {
                /// The 6-digit BLIK code that a customer has generated using their banking application.
                public var code: String?
                /// Details of the BLIK mandate.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    code: String? = nil,
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.code = code
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }

                /// Details of the BLIK mandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Expiry date of the mandate.
                    public var expiresAt: Date?

                    public init(
                        expiresAt: Date? = nil
                    ) {
                        self.expiresAt = expiresAt
                    }
                }
            }

            public struct Boleto: Codable, Hashable, Sendable {
                /// The number of calendar days before a Boleto voucher expires.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Card: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// A single-use `cvc_update` Token that represents a card CVC value.
                public var cvcToken: String?
                /// Installment configuration for payments attempted on this PaymentIntent.
                public var installments: Installments?
                /// Configuration options for setting up an eMandate for cards issued in India.
                public var mandateOptions: MandateOptions?
                /// When specified, this parameter indicates that a transaction will be marked as MOTO (Mail Order Telephone Order) and.
                public var moto: Bool?
                /// Selected network to process this PaymentIntent on.
                public var network: Network?
                /// Request ability to capture beyond the standard authorization validity window for this PaymentIntent.
                public var requestExtendedAuthorization: RequestExtendedAuthorization?
                /// Request ability to increment the authorization for this PaymentIntent.
                public var requestIncrementalAuthorization: RequestIncrementalAuthorization?
                /// Request ability to make multiple captures for this PaymentIntent.
                public var requestMulticapture: RequestMulticapture?
                /// Request ability to overcapture for this PaymentIntent.
                public var requestOvercapture: RequestOvercapture?
                /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                public var requestThreeDSecure: RequestThreeDSecure?
                /// When enabled, using a card that is attached to a customer will require the CVC to be provided again (i.e.
                public var requireCvcRecollection: Bool?
                /// Set to indicate the future transaction type usage for the card being set up.
                public var setupCredentialUsage: SetupCredentialUsage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Provides information about a card payment that customers see on their statements.
                public var statementDescriptorSuffixKana: String?
                /// Provides information about a card payment that customers see on their statements.
                public var statementDescriptorSuffixKanji: String?
                /// Use this parameter in scenarios where you collect card details and charge them later.
                public var storedCredentialUsage: StoredCredentialUsage?
                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public var threeDSecure: ThreeDSecure?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    cvcToken: String? = nil,
                    installments: Installments? = nil,
                    mandateOptions: MandateOptions? = nil,
                    moto: Bool? = nil,
                    network: Network? = nil,
                    requestExtendedAuthorization: RequestExtendedAuthorization? = nil,
                    requestIncrementalAuthorization: RequestIncrementalAuthorization? = nil,
                    requestMulticapture: RequestMulticapture? = nil,
                    requestOvercapture: RequestOvercapture? = nil,
                    requestThreeDSecure: RequestThreeDSecure? = nil,
                    requireCvcRecollection: Bool? = nil,
                    setupCredentialUsage: SetupCredentialUsage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    statementDescriptorSuffixKana: String? = nil,
                    statementDescriptorSuffixKanji: String? = nil,
                    storedCredentialUsage: StoredCredentialUsage? = nil,
                    threeDSecure: ThreeDSecure? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.cvcToken = cvcToken
                    self.installments = installments
                    self.mandateOptions = mandateOptions
                    self.moto = moto
                    self.network = network
                    self.requestExtendedAuthorization = requestExtendedAuthorization
                    self.requestIncrementalAuthorization = requestIncrementalAuthorization
                    self.requestMulticapture = requestMulticapture
                    self.requestOvercapture = requestOvercapture
                    self.requestThreeDSecure = requestThreeDSecure
                    self.requireCvcRecollection = requireCvcRecollection
                    self.setupCredentialUsage = setupCredentialUsage
                    self.setupFutureUsage = setupFutureUsage
                    self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
                    self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
                    self.storedCredentialUsage = storedCredentialUsage
                    self.threeDSecure = threeDSecure
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum Network: String, Codable, Hashable, Sendable {
                    case amex
                    case cartesBancaires = "cartes_bancaires"
                    case diners
                    case discover
                    case eftposAu = "eftpos_au"
                    case girocard
                    case interac
                    case jcb
                    case link
                    case mastercard
                    case unionpay
                    case unknown
                    case visa
                }

                public enum RequestExtendedAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestIncrementalAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestMulticapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestOvercapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestThreeDSecure: String, Codable, Hashable, Sendable {
                    case `any`
                    case automatic
                    case challenge
                }

                public enum SetupCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum StoredCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                /// Installment configuration for payments attempted on this PaymentIntent.
                public struct Installments: Codable, Hashable, Sendable {
                    /// Setting to true enables installments for this PaymentIntent.
                    public var enabled: Bool?
                    /// The selected installment plan to use for this payment attempt.
                    public var plan: Stripe.Clearable<Plan>?

                    public init(
                        enabled: Bool? = nil,
                        plan: Stripe.Clearable<Plan>? = nil
                    ) {
                        self.enabled = enabled
                        self.plan = plan
                    }

                    public struct Plan: Codable, Hashable, Sendable {
                        /// For `fixed_count` installment plans, this is required.
                        public var count: Int?
                        /// For `fixed_count` installment plans, this is required.
                        public var interval: String?
                        /// Type of installment plan, one of `fixed_count`, `bonus`, or `revolving`.
                        public var `type`: Type

                        public init(
                            count: Int? = nil,
                            interval: String? = nil,
                            `type`: Type
                        ) {
                            self.count = count
                            self.interval = interval
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case bonus
                            case fixedCount = "fixed_count"
                            case revolving
                        }
                    }
                }

                /// Configuration options for setting up an eMandate for cards issued in India.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments, specified in the presentment currency.
                    public var amount: Int
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?
                    /// Specifies payment frequency.
                    public var interval: Interval
                    /// The number of intervals between payments.
                    public var intervalCount: Int?
                    /// Unique identifier for the mandate or subscription.
                    public var reference: String
                    /// Start date of the mandate or subscription.
                    public var startDate: Date
                    /// Specifies the type of mandates supported.
                    public var supportedTypes: [String]?

                    public init(
                        amount: Int,
                        amountType: AmountType,
                        description: String? = nil,
                        endDate: Date? = nil,
                        interval: Interval,
                        intervalCount: Int? = nil,
                        reference: String,
                        startDate: Date,
                        supportedTypes: [String]? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.reference = reference
                        self.startDate = startDate
                        self.supportedTypes = supportedTypes
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case sporadic
                        case week
                        case year
                    }
                }

                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public struct ThreeDSecure: Codable, Hashable, Sendable {
                    /// The `transStatus` returned from the card Issuer’s ACS in the ARes.
                    public var aresTransStatus: AresTransStatus?
                    /// The cryptogram, also known as the "authentication value" (AAV, CAVV or AEVV).
                    public var cryptogram: String
                    /// The Electronic Commerce Indicator (ECI) is returned by your 3D Secure provider and indicates what degree of.
                    public var electronicCommerceIndicator: ElectronicCommerceIndicator?
                    /// The exemption requested via 3DS and accepted by the issuer at authentication time.
                    public var exemptionIndicator: ExemptionIndicator?
                    /// Network specific 3DS fields.
                    public var networkOptions: NetworkOptions?
                    /// The challenge indicator (`threeDSRequestorChallengeInd`) which was requested in the AReq sent to the card Issuer's.
                    public var requestorChallengeIndicator: String?
                    /// For 3D Secure 1, the XID.
                    public var transactionId: String
                    /// The version of 3D Secure that was performed.
                    public var version: Version

                    public init(
                        aresTransStatus: AresTransStatus? = nil,
                        cryptogram: String,
                        electronicCommerceIndicator: ElectronicCommerceIndicator? = nil,
                        exemptionIndicator: ExemptionIndicator? = nil,
                        networkOptions: NetworkOptions? = nil,
                        requestorChallengeIndicator: String? = nil,
                        transactionId: String,
                        version: Version
                    ) {
                        self.aresTransStatus = aresTransStatus
                        self.cryptogram = cryptogram
                        self.electronicCommerceIndicator = electronicCommerceIndicator
                        self.exemptionIndicator = exemptionIndicator
                        self.networkOptions = networkOptions
                        self.requestorChallengeIndicator = requestorChallengeIndicator
                        self.transactionId = transactionId
                        self.version = version
                    }

                    public enum AresTransStatus: String, Codable, Hashable, Sendable {
                        case A
                        case C
                        case I
                        case N
                        case R
                        case U
                        case Y
                    }

                    public enum ElectronicCommerceIndicator: String, Codable, Hashable, Sendable {
                        case value01 = "01"
                        case value02 = "02"
                        case value05 = "05"
                        case value06 = "06"
                        case value07 = "07"
                    }

                    public enum ExemptionIndicator: String, Codable, Hashable, Sendable {
                        case lowRisk = "low_risk"
                        case none
                    }

                    public enum Version: String, Codable, Hashable, Sendable {
                        case value1_0_2 = "1.0.2"
                        case value2_1_0 = "2.1.0"
                        case value2_2_0 = "2.2.0"
                        case value2_3_0 = "2.3.0"
                        case value2_3_1 = "2.3.1"
                    }

                    /// Network specific 3DS fields.
                    public struct NetworkOptions: Codable, Hashable, Sendable {
                        /// Cartes Bancaires-specific 3DS fields.
                        public var cartesBancaires: CartesBancaires?

                        public init(
                            cartesBancaires: CartesBancaires? = nil
                        ) {
                            self.cartesBancaires = cartesBancaires
                        }

                        /// Cartes Bancaires-specific 3DS fields.
                        public struct CartesBancaires: Codable, Hashable, Sendable {
                            /// The cryptogram calculation algorithm used by the card Issuer's ACS to calculate the Authentication cryptogram.
                            public var cbAvalgo: CbAvalgo
                            /// The exemption indicator returned from Cartes Bancaires in the ARes.
                            public var cbExemption: String?
                            /// The risk score returned from Cartes Bancaires in the ARes.
                            public var cbScore: Int?

                            public init(
                                cbAvalgo: CbAvalgo,
                                cbExemption: String? = nil,
                                cbScore: Int? = nil
                            ) {
                                self.cbAvalgo = cbAvalgo
                                self.cbExemption = cbExemption
                                self.cbScore = cbScore
                            }

                            public enum CbAvalgo: String, Codable, Hashable, Sendable {
                                case value0 = "0"
                                case value1 = "1"
                                case value2 = "2"
                                case value3 = "3"
                                case value4 = "4"
                                case A
                            }
                        }
                    }
                }
            }

            public struct CardPresent: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Request ability to capture this payment beyond the standard authorization validity window.
                public var requestExtendedAuthorization: Bool?
                /// Request ability to increment this PaymentIntent if the combination of MCC and card brand is eligible.
                public var requestIncrementalAuthorizationSupport: Bool?
                /// Network routing priority on co-branded EMV cards supporting domestic debit and international card schemes.
                public var routing: Routing?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    requestExtendedAuthorization: Bool? = nil,
                    requestIncrementalAuthorizationSupport: Bool? = nil,
                    routing: Routing? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.requestExtendedAuthorization = requestExtendedAuthorization
                    self.requestIncrementalAuthorizationSupport = requestIncrementalAuthorizationSupport
                    self.routing = routing
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case manual
                    case manualPreferred = "manual_preferred"
                }

                /// Network routing priority on co-branded EMV cards supporting domestic debit and international card schemes.
                public struct Routing: Codable, Hashable, Sendable {
                    /// Routing requested priority.
                    public var requestedPriority: RequestedPriority?

                    public init(
                        requestedPriority: RequestedPriority? = nil
                    ) {
                        self.requestedPriority = requestedPriority
                    }

                    public enum RequestedPriority: String, Codable, Hashable, Sendable {
                        case domestic
                        case international
                    }
                }
            }

            public struct Cashapp: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Crypto: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct CustomerBalance: Codable, Hashable, Sendable {
                /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                public var bankTransfer: BankTransfer?
                /// The funding method type to be used when there are not enough funds in the customer balance.
                public var fundingType: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    bankTransfer: BankTransfer? = nil,
                    fundingType: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.bankTransfer = bankTransfer
                    self.fundingType = fundingType
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                public struct BankTransfer: Codable, Hashable, Sendable {
                    /// Configuration for the eu_bank_transfer funding type.
                    public var euBankTransfer: EuBankTransfer?
                    /// List of address types that should be returned in the financial_addresses response.
                    public var requestedAddressTypes: [RequestedAddressTypes]?
                    /// The list of bank transfer types that this PaymentIntent is allowed to use for funding Permitted values include.
                    public var `type`: Type

                    public init(
                        euBankTransfer: EuBankTransfer? = nil,
                        requestedAddressTypes: [RequestedAddressTypes]? = nil,
                        `type`: Type
                    ) {
                        self.euBankTransfer = euBankTransfer
                        self.requestedAddressTypes = requestedAddressTypes
                        self.`type` = `type`
                    }

                    public enum RequestedAddressTypes: String, Codable, Hashable, Sendable {
                        case aba
                        case iban
                        case sepa
                        case sortCode = "sort_code"
                        case spei
                        case swift
                        case zengin
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case euBankTransfer = "eu_bank_transfer"
                        case gbBankTransfer = "gb_bank_transfer"
                        case jpBankTransfer = "jp_bank_transfer"
                        case mxBankTransfer = "mx_bank_transfer"
                        case usBankTransfer = "us_bank_transfer"
                    }

                    /// Configuration for the eu_bank_transfer funding type.
                    public struct EuBankTransfer: Codable, Hashable, Sendable {
                        /// The desired country code of the bank account information.
                        public var country: String

                        public init(
                            country: String
                        ) {
                            self.country = country
                        }
                    }
                }
            }

            public struct Eps: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Fpx: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Giropay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Grabpay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Ideal: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct KakaoPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Klarna: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// On-demand details if setting up or charging an on-demand payment.
                public var onDemand: OnDemand?
                /// Preferred language of the Klarna authorization page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Subscription details if setting up or charging a subscription.
                public var subscriptions: Stripe.Clearable<[Subscriptions]>?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    onDemand: OnDemand? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    subscriptions: Stripe.Clearable<[Subscriptions]>? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.onDemand = onDemand
                    self.preferredLocale = preferredLocale
                    self.setupFutureUsage = setupFutureUsage
                    self.subscriptions = subscriptions
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deCH = "de-CH"
                    case deDE = "de-DE"
                    case elGR = "el-GR"
                    case enAT = "en-AT"
                    case enAU = "en-AU"
                    case enBE = "en-BE"
                    case enCA = "en-CA"
                    case enCH = "en-CH"
                    case enCZ = "en-CZ"
                    case enDE = "en-DE"
                    case enDK = "en-DK"
                    case enES = "en-ES"
                    case enFI = "en-FI"
                    case enFR = "en-FR"
                    case enGB = "en-GB"
                    case enGR = "en-GR"
                    case enIE = "en-IE"
                    case enIT = "en-IT"
                    case enNL = "en-NL"
                    case enNO = "en-NO"
                    case enNZ = "en-NZ"
                    case enPL = "en-PL"
                    case enPT = "en-PT"
                    case enRO = "en-RO"
                    case enSE = "en-SE"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case esUS = "es-US"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frCA = "fr-CA"
                    case frCH = "fr-CH"
                    case frFR = "fr-FR"
                    case itCH = "it-CH"
                    case itIT = "it-IT"
                    case nbNO = "nb-NO"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case roRO = "ro-RO"
                    case svFI = "sv-FI"
                    case svSE = "sv-SE"
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// On-demand details if setting up or charging an on-demand payment.
                public struct OnDemand: Codable, Hashable, Sendable {
                    /// Your average amount value.
                    public var averageAmount: Int?
                    /// The maximum value you may charge a customer per purchase.
                    public var maximumAmount: Int?
                    /// The lowest or minimum value you may charge a customer per purchase.
                    public var minimumAmount: Int?
                    /// Interval at which the customer is making purchases.
                    public var purchaseInterval: PurchaseInterval?
                    /// The number of `purchase_interval` between charges.
                    public var purchaseIntervalCount: Int?

                    public init(
                        averageAmount: Int? = nil,
                        maximumAmount: Int? = nil,
                        minimumAmount: Int? = nil,
                        purchaseInterval: PurchaseInterval? = nil,
                        purchaseIntervalCount: Int? = nil
                    ) {
                        self.averageAmount = averageAmount
                        self.maximumAmount = maximumAmount
                        self.minimumAmount = minimumAmount
                        self.purchaseInterval = purchaseInterval
                        self.purchaseIntervalCount = purchaseIntervalCount
                    }

                    public enum PurchaseInterval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }
                }

                public struct Subscriptions: Codable, Hashable, Sendable {
                    /// Unit of time between subscription charges.
                    public var interval: Interval
                    /// The number of intervals (specified in the `interval` attribute) between subscription charges.
                    public var intervalCount: Int?
                    /// Name for subscription.
                    public var name: String?
                    /// Describes the upcoming charge for this subscription.
                    public var nextBilling: NextBilling?
                    /// A non-customer-facing reference to correlate subscription charges in the Klarna app.
                    public var reference: String

                    public init(
                        interval: Interval,
                        intervalCount: Int? = nil,
                        name: String? = nil,
                        nextBilling: NextBilling? = nil,
                        reference: String
                    ) {
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.name = name
                        self.nextBilling = nextBilling
                        self.reference = reference
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }

                    /// Describes the upcoming charge for this subscription.
                    public struct NextBilling: Codable, Hashable, Sendable {
                        /// The amount of the next charge for the subscription.
                        public var amount: Int
                        /// The date of the next charge for the subscription in YYYY-MM-DD format.
                        public var date: String

                        public init(
                            amount: Int,
                            date: String
                        ) {
                            self.amount = amount
                            self.date = date
                        }
                    }
                }
            }

            public struct Konbini: Codable, Hashable, Sendable {
                /// An optional 10 to 11 digit numeric-only string determining the confirmation code at applicable convenience stores.
                public var confirmationNumber: String?
                /// The number of calendar days (between 1 and 60) after which Konbini payment instructions will expire.
                public var expiresAfterDays: Stripe.Clearable<Int>?
                /// The timestamp at which the Konbini payment instructions will expire.
                public var expiresAt: Stripe.Clearable<Date>?
                /// A product descriptor of up to 22 characters, which will appear to customers at the convenience store.
                public var productDescription: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    confirmationNumber: String? = nil,
                    expiresAfterDays: Stripe.Clearable<Int>? = nil,
                    expiresAt: Stripe.Clearable<Date>? = nil,
                    productDescription: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.confirmationNumber = confirmationNumber
                    self.expiresAfterDays = expiresAfterDays
                    self.expiresAt = expiresAt
                    self.productDescription = productDescription
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct KrCard: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Link: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// [Deprecated] This is a legacy parameter that no longer has any function.
                public var persistentToken: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    persistentToken: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.persistentToken = persistentToken
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct MbWay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Mobilepay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Multibanco: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct NaverPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Oxxo: Codable, Hashable, Sendable {
                /// The number of calendar days before an OXXO voucher expires.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct P24: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?
                /// Confirm that the payer has accepted the P24 terms and conditions.
                public var tosShownAndAccepted: Bool?

                public init(
                    setupFutureUsage: String? = nil,
                    tosShownAndAccepted: Bool? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.tosShownAndAccepted = tosShownAndAccepted
                }
            }

            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Payco: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Paynow: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Paypal: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Preferred locale of the PayPal checkout page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// A reference of the PayPal transaction visible to customer which is mapped to PayPal's invoice ID.
                public var reference: String?
                /// The risk correlation ID for an on-session payment using a saved PayPal payment method.
                public var riskCorrelationId: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    reference: String? = nil,
                    riskCorrelationId: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.preferredLocale = preferredLocale
                    self.reference = reference
                    self.riskCorrelationId = riskCorrelationId
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deDE = "de-DE"
                    case deLU = "de-LU"
                    case elGR = "el-GR"
                    case enGB = "en-GB"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frFR = "fr-FR"
                    case frLU = "fr-LU"
                    case huHU = "hu-HU"
                    case itIT = "it-IT"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case skSK = "sk-SK"
                    case svSE = "sv-SE"
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Payto: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount that will be collected.
                    public var amount: Stripe.Clearable<Int>?
                    /// The type of amount that will be collected.
                    public var amountType: AmountType?
                    /// Date, in YYYY-MM-DD format, after which payments will not be collected.
                    public var endDate: String?
                    /// The periodicity at which payments will be collected.
                    public var paymentSchedule: PaymentSchedule?
                    /// The number of payments that will be made during a payment period.
                    public var paymentsPerPeriod: Stripe.Clearable<Int>?
                    /// The purpose for which payments are made.
                    public var purpose: Purpose?

                    public init(
                        amount: Stripe.Clearable<Int>? = nil,
                        amountType: AmountType? = nil,
                        endDate: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        paymentsPerPeriod: Stripe.Clearable<Int>? = nil,
                        purpose: Purpose? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.endDate = endDate
                        self.paymentSchedule = paymentSchedule
                        self.paymentsPerPeriod = paymentsPerPeriod
                        self.purpose = purpose
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case value = ""
                        case fixed
                        case maximum
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case value = ""
                        case adhoc
                        case annual
                        case daily
                        case fortnightly
                        case monthly
                        case quarterly
                        case semiAnnual = "semi_annual"
                        case weekly
                    }

                    public enum Purpose: String, Codable, Hashable, Sendable {
                        case value = ""
                        case dependantSupport = "dependant_support"
                        case government
                        case loan
                        case mortgage
                        case other
                        case pension
                        case personal
                        case retail
                        case salary
                        case tax
                        case utility
                    }
                }
            }

            public struct Pix: Codable, Hashable, Sendable {
                /// Determines if the amount includes the IOF tax.
                public var amountIncludesIof: AmountIncludesIof?
                /// The number of seconds after PaymentIntent confirmation when the Pix expires (between 60 and 1209600, inclusive).
                public var expiresAfterSeconds: Int?
                /// The absolute Unix timestamp at which the Pix expires, between 60 and 1209600 seconds from the current time.
                public var expiresAt: Date?
                /// Additional fields for mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    amountIncludesIof: AmountIncludesIof? = nil,
                    expiresAfterSeconds: Int? = nil,
                    expiresAt: Date? = nil,
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.amountIncludesIof = amountIncludesIof
                    self.expiresAfterSeconds = expiresAfterSeconds
                    self.expiresAt = expiresAt
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                    case always
                    case never
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for mandate creation.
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

                    public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                        case always
                        case never
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case halfyearly
                        case monthly
                        case quarterly
                        case weekly
                        case yearly
                    }
                }
            }

            public struct Promptpay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct RevolutPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct SamsungPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Satispay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Scalapay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?

                public init(
                    captureMethod: CaptureMethod? = nil
                ) {
                    self.captureMethod = captureMethod
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct SepaDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Prefix used to generate the Mandate reference.
                    public var referencePrefix: String?

                    public init(
                        referencePrefix: String? = nil
                    ) {
                        self.referencePrefix = referencePrefix
                    }
                }
            }

            public struct Sequra: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Sofort: Codable, Hashable, Sendable {
                /// Language shown to the payer on redirect.
                public var preferredLanguage: PreferredLanguage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    preferredLanguage: PreferredLanguage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.preferredLanguage = preferredLanguage
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum PreferredLanguage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case de
                    case en
                    case es
                    case fr
                    case it
                    case nl
                    case pl
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Sunbit: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Swish: Codable, Hashable, Sendable {
                /// A reference for this payment to be displayed in the Swish app.
                public var reference: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    reference: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.reference = reference
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Twint: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
                public var mandateOptions: MandateOptions?
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Configuration options for setting up an eMandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments.
                    public var amount: Int?
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType?
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?

                    public init(
                        amount: Int? = nil,
                        amountType: AmountType? = nil,
                        description: String? = nil,
                        endDate: Date? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }
                }
            }

            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Additional fields for Financial Connections Session creation.
                public var financialConnections: FinancialConnections?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Additional fields for network related functions.
                public var networks: Networks?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// The purpose of the transaction.
                public var transactionPurpose: TransactionPurpose?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    financialConnections: FinancialConnections? = nil,
                    mandateOptions: MandateOptions? = nil,
                    networks: Networks? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil,
                    transactionPurpose: TransactionPurpose? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.financialConnections = financialConnections
                    self.mandateOptions = mandateOptions
                    self.networks = networks
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                    self.transactionPurpose = transactionPurpose
                    self.verificationMethod = verificationMethod
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum TransactionPurpose: String, Codable, Hashable, Sendable {
                    case value = ""
                    case goods
                    case other
                    case services
                    case unspecified
                }

                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                    case microdeposits
                }

                /// Additional fields for Financial Connections Session creation.
                public struct FinancialConnections: Codable, Hashable, Sendable {
                    /// Provide filters for the linked accounts that the customer can select for the payment method.
                    public var filters: Filters?
                    /// The list of permissions to request.
                    public var permissions: [Permissions]?
                    /// List of data features that you would like to retrieve upon account creation.
                    public var prefetch: [Prefetch]?
                    /// For webview integrations only.
                    public var returnUrl: String?

                    public init(
                        filters: Filters? = nil,
                        permissions: [Permissions]? = nil,
                        prefetch: [Prefetch]? = nil,
                        returnUrl: String? = nil
                    ) {
                        self.filters = filters
                        self.permissions = permissions
                        self.prefetch = prefetch
                        self.returnUrl = returnUrl
                    }

                    public enum Permissions: String, Codable, Hashable, Sendable {
                        case balances
                        case ownership
                        case paymentMethod = "payment_method"
                        case transactions
                    }

                    public enum Prefetch: String, Codable, Hashable, Sendable {
                        case balances
                        case ownership
                        case transactions
                    }

                    /// Provide filters for the linked accounts that the customer can select for the payment method.
                    public struct Filters: Codable, Hashable, Sendable {
                        /// The account subcategories to use to filter for selectable accounts.
                        public var accountSubcategories: [AccountSubcategories]?

                        public init(
                            accountSubcategories: [AccountSubcategories]? = nil
                        ) {
                            self.accountSubcategories = accountSubcategories
                        }

                        public enum AccountSubcategories: String, Codable, Hashable, Sendable {
                            case checking
                            case savings
                        }
                    }
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// The method used to collect offline mandate customer acceptance.
                    public var collectionMethod: CollectionMethod?

                    public init(
                        collectionMethod: CollectionMethod? = nil
                    ) {
                        self.collectionMethod = collectionMethod
                    }

                    public enum CollectionMethod: String, Codable, Hashable, Sendable {
                        case value = ""
                        case paper
                    }
                }

                /// Additional fields for network related functions.
                public struct Networks: Codable, Hashable, Sendable {
                    /// Triggers validations to run across the selected networks.
                    public var requested: [Requested]?

                    public init(
                        requested: [Requested]? = nil
                    ) {
                        self.requested = requested
                    }

                    public enum Requested: String, Codable, Hashable, Sendable {
                        case ach
                        case usDomesticWire = "us_domestic_wire"
                    }
                }
            }

            public struct WechatPay: Codable, Hashable, Sendable {
                /// The app ID registered with WeChat Pay.
                public var appId: String?
                /// The client type that the end customer will pay from.
                public var client: Client?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    appId: String? = nil,
                    client: Client? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.appId = appId
                    self.client = client
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum Client: String, Codable, Hashable, Sendable {
                    case android
                    case ios
                    case web
                }
            }

            public struct Zip: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }
        }

        /// Options to configure Radar.
        public struct RadarOptions: Codable, Hashable, Sendable {
            /// The referrer URL of the current checkout session.
            public var referrer: String?
            /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
            public var session: String?

            public init(
                referrer: String? = nil,
                session: String? = nil
            ) {
                self.referrer = referrer
                self.session = session
            }
        }

        /// Shipping information for this PaymentIntent.
        public struct Shipping: Codable, Hashable, Sendable {
            /// Shipping address.
            public var address: Address
            /// The delivery service that shipped a physical product, such as Fedex, UPS, USPS, etc.
            public var carrier: String?
            /// Recipient name.
            public var name: String
            /// Recipient phone (including extension).
            public var phone: String?
            /// The tracking number for a physical product, obtained from the delivery service.
            public var trackingNumber: String?

            public init(
                address: Address,
                carrier: String? = nil,
                name: String,
                phone: String? = nil,
                trackingNumber: String? = nil
            ) {
                self.address = address
                self.carrier = carrier
                self.name = name
                self.phone = phone
                self.trackingNumber = trackingNumber
            }

            /// Shipping address.
            public struct Address: Codable, Hashable, Sendable {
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

        /// The parameters that you can use to automatically create a Transfer.
        public struct TransferData: Codable, Hashable, Sendable {
            /// The amount that will be transferred automatically when a charge succeeds.
            public var amount: Int?
            /// An arbitrary string attached to the transfer.
            public var description: String?
            /// If specified, successful charges will be attributed to the destination account for tax reporting, and the funds from.
            public var destination: String
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: Stripe.Clearable<[String: String]>?
            /// The data with which to populate the destination payment.
            public var paymentData: PaymentData?

            public init(
                amount: Int? = nil,
                description: String? = nil,
                destination: String,
                metadata: Stripe.Clearable<[String: String]>? = nil,
                paymentData: PaymentData? = nil
            ) {
                self.amount = amount
                self.description = description
                self.destination = destination
                self.metadata = metadata
                self.paymentData = paymentData
            }

            /// The data with which to populate the destination payment.
            public struct PaymentData: Codable, Hashable, Sendable {
                /// An arbitrary string attached to the destination payment.
                public var description: String?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: Stripe.Clearable<[String: String]>?

                public init(
                    description: String? = nil,
                    metadata: Stripe.Clearable<[String: String]>? = nil
                ) {
                    self.description = description
                    self.metadata = metadata
                }
            }
        }
    }

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}

// POST /v1/payment_intents/{intent}/increment_authorization
extension Stripe.PaymentIntents.PaymentIntent.IncrementAuthorization {
    public struct Request: Codable, Hashable, Sendable {
        /// The updated total amount that you intend to collect from the cardholder.
        public var amount: Int
        /// Provides industry-specific information about the amount.
        public var amountDetails: AmountDetails?
        /// The amount of the application fee (if any) that will be requested to be applied to the payment and transferred to the.
        public var applicationFeeAmount: Int?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Automations to be run during the PaymentIntent lifecycle.
        public var hooks: Hooks?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: [String: String]?
        /// Provides industry-specific information about the charge.
        public var paymentDetails: PaymentDetails?
        /// Text that appears on the customer's statement as the statement descriptor for a non-card or card charge.
        public var statementDescriptor: String?
        /// The parameters used to automatically create a transfer after the payment is captured.
        public var transferData: TransferData?

        public init(
            amount: Int,
            amountDetails: AmountDetails? = nil,
            applicationFeeAmount: Int? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            hooks: Hooks? = nil,
            metadata: [String: String]? = nil,
            paymentDetails: PaymentDetails? = nil,
            statementDescriptor: String? = nil,
            transferData: TransferData? = nil
        ) {
            self.amount = amount
            self.amountDetails = amountDetails
            self.applicationFeeAmount = applicationFeeAmount
            self.description = description
            self.expand = expand
            self.hooks = hooks
            self.metadata = metadata
            self.paymentDetails = paymentDetails
            self.statementDescriptor = statementDescriptor
            self.transferData = transferData
        }

        /// Provides industry-specific information about the amount.
        public struct AmountDetails: Codable, Hashable, Sendable {
            /// The total discount applied on the transaction represented in the smallest currency unit.
            public var discountAmount: Stripe.Clearable<Int>?
            /// Set to `false` to return arithmetic validation errors in the response without failing the request.
            public var enforceArithmeticValidation: Bool?
            /// A list of line items, each containing information about a product in the PaymentIntent.
            public var lineItems: Stripe.Clearable<[LineItems]>?
            /// Contains information about the shipping portion of the amount.
            public var shipping: Stripe.Clearable<Shipping>?
            /// Contains information about the tax portion of the amount.
            public var tax: Stripe.Clearable<Tax>?

            public init(
                discountAmount: Stripe.Clearable<Int>? = nil,
                enforceArithmeticValidation: Bool? = nil,
                lineItems: Stripe.Clearable<[LineItems]>? = nil,
                shipping: Stripe.Clearable<Shipping>? = nil,
                tax: Stripe.Clearable<Tax>? = nil
            ) {
                self.discountAmount = discountAmount
                self.enforceArithmeticValidation = enforceArithmeticValidation
                self.lineItems = lineItems
                self.shipping = shipping
                self.tax = tax
            }

            public struct LineItems: Codable, Hashable, Sendable {
                /// The discount applied on this line item represented in the smallest currency unit.
                public var discountAmount: Int?
                /// Payment method-specific information for line items.
                public var paymentMethodOptions: PaymentMethodOptions?
                /// The product code of the line item, such as an SKU.
                public var productCode: String?
                /// The product name of the line item.
                public var productName: String
                /// The quantity of items.
                public var quantity: Int
                /// Contains information about the tax on the item.
                public var tax: Tax?
                /// The unit cost of the line item represented in the smallest currency unit.
                public var unitCost: Int
                /// A unit of measure for the line item, such as gallons, feet, meters, etc.
                public var unitOfMeasure: String?

                public init(
                    discountAmount: Int? = nil,
                    paymentMethodOptions: PaymentMethodOptions? = nil,
                    productCode: String? = nil,
                    productName: String,
                    quantity: Int,
                    tax: Tax? = nil,
                    unitCost: Int,
                    unitOfMeasure: String? = nil
                ) {
                    self.discountAmount = discountAmount
                    self.paymentMethodOptions = paymentMethodOptions
                    self.productCode = productCode
                    self.productName = productName
                    self.quantity = quantity
                    self.tax = tax
                    self.unitCost = unitCost
                    self.unitOfMeasure = unitOfMeasure
                }

                /// Payment method-specific information for line items.
                public struct PaymentMethodOptions: Codable, Hashable, Sendable {
                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public var card: Card?
                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public var cardPresent: CardPresent?
                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public var klarna: Klarna?
                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public var paypal: Paypal?

                    public init(
                        card: Card? = nil,
                        cardPresent: CardPresent? = nil,
                        klarna: Klarna? = nil,
                        paypal: Paypal? = nil
                    ) {
                        self.card = card
                        self.cardPresent = cardPresent
                        self.klarna = klarna
                        self.paypal = paypal
                    }

                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public struct Card: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public struct CardPresent: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public struct Klarna: Codable, Hashable, Sendable {
                        /// URL to an image for the product.
                        public var imageUrl: String?
                        /// URL to the product page.
                        public var productUrl: String?
                        /// Unique reference for this line item to correlate it with your system’s internal records.
                        public var reference: String?
                        /// Reference for the subscription this line item is for.
                        public var subscriptionReference: String?

                        public init(
                            imageUrl: String? = nil,
                            productUrl: String? = nil,
                            reference: String? = nil,
                            subscriptionReference: String? = nil
                        ) {
                            self.imageUrl = imageUrl
                            self.productUrl = productUrl
                            self.reference = reference
                            self.subscriptionReference = subscriptionReference
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public struct Paypal: Codable, Hashable, Sendable {
                        /// Type of the line item.
                        public var category: Category?
                        /// Description of the line item.
                        public var description: String?
                        /// The Stripe account ID of the connected account that sells the item.
                        public var soldBy: String?

                        public init(
                            category: Category? = nil,
                            description: String? = nil,
                            soldBy: String? = nil
                        ) {
                            self.category = category
                            self.description = description
                            self.soldBy = soldBy
                        }

                        public enum Category: String, Codable, Hashable, Sendable {
                            case digitalGoods = "digital_goods"
                            case donation
                            case physicalGoods = "physical_goods"
                        }
                    }
                }

                /// Contains information about the tax on the item.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The total amount of tax on a single line item represented in the smallest currency unit.
                    public var totalTaxAmount: Int

                    public init(
                        totalTaxAmount: Int
                    ) {
                        self.totalTaxAmount = totalTaxAmount
                    }
                }
            }

            public struct Shipping: Codable, Hashable, Sendable {
                /// If a physical good is being shipped, the cost of shipping represented in the smallest currency unit.
                public var amount: Stripe.Clearable<Int>?
                /// If a physical good is being shipped, the postal code of where it is being shipped from.
                public var fromPostalCode: String?
                /// If a physical good is being shipped, the postal code of where it is being shipped to.
                public var toPostalCode: String?

                public init(
                    amount: Stripe.Clearable<Int>? = nil,
                    fromPostalCode: String? = nil,
                    toPostalCode: String? = nil
                ) {
                    self.amount = amount
                    self.fromPostalCode = fromPostalCode
                    self.toPostalCode = toPostalCode
                }
            }

            public struct Tax: Codable, Hashable, Sendable {
                /// The total amount of tax on the transaction represented in the smallest currency unit.
                public var totalTaxAmount: Int

                public init(
                    totalTaxAmount: Int
                ) {
                    self.totalTaxAmount = totalTaxAmount
                }
            }
        }

        /// Automations to be run during the PaymentIntent lifecycle.
        public struct Hooks: Codable, Hashable, Sendable {
            /// Arguments passed in automations.
            public var inputs: Inputs?

            public init(
                inputs: Inputs? = nil
            ) {
                self.inputs = inputs
            }

            /// Arguments passed in automations.
            public struct Inputs: Codable, Hashable, Sendable {
                /// Tax arguments for automations.
                public var tax: Tax?

                public init(
                    tax: Tax? = nil
                ) {
                    self.tax = tax
                }

                /// Tax arguments for automations.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The TaxCalculation id.
                    public var calculation: String

                    public init(
                        calculation: String
                    ) {
                        self.calculation = calculation
                    }
                }
            }
        }

        /// Provides industry-specific information about the charge.
        public struct PaymentDetails: Codable, Hashable, Sendable {
            /// A unique value to identify the customer.
            public var customerReference: String?
            /// A unique value assigned by the business to identify the transaction.
            public var orderReference: String?

            public init(
                customerReference: String? = nil,
                orderReference: String? = nil
            ) {
                self.customerReference = customerReference
                self.orderReference = orderReference
            }
        }

        /// The parameters used to automatically create a transfer after the payment is captured.
        public struct TransferData: Codable, Hashable, Sendable {
            /// The amount that will be transferred automatically when a charge succeeds.
            public var amount: Int?

            public init(
                amount: Int? = nil
            ) {
                self.amount = amount
            }
        }
    }

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}

// GET /v1/payment_intents
extension Stripe.PaymentIntents.PaymentIntent.List {
    public struct Request: Codable, Hashable, Sendable {
        /// A filter on the list, based on the object `created` field.
        public var created: Stripe.RangeQuery?
        /// Only return PaymentIntents for the customer that this customer ID specifies.
        public var customer: String?
        /// Only return PaymentIntents for the account representing the customer that this ID specifies.
        public var customerAccount: String?
        /// A cursor for use in pagination.
        public var endingBefore: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for use in pagination.
        public var startingAfter: String?

        public init(
            created: Stripe.RangeQuery? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }

    public typealias Response = Stripe.Page<Stripe.PaymentIntents.PaymentIntent>
}

// GET /v1/payment_intents/{intent}
extension Stripe.PaymentIntents.PaymentIntent.Retrieve {
    public struct Request: Codable, Hashable, Sendable {
        /// The client secret of the PaymentIntent.
        public var clientSecret: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            clientSecret: String? = nil,
            expand: [String]? = nil
        ) {
            self.clientSecret = clientSecret
            self.expand = expand
        }
    }

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}

// GET /v1/payment_intents/search
extension Stripe.PaymentIntents.PaymentIntent.Search {
    public struct Request: Codable, Hashable, Sendable {
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// A limit on the number of objects to be returned.
        public var limit: Int?
        /// A cursor for pagination across multiple pages of results.
        public var page: String?
        /// The search query string.
        public var query: String

        public init(
            expand: [String]? = nil,
            limit: Int? = nil,
            page: String? = nil,
            query: String
        ) {
            self.expand = expand
            self.limit = limit
            self.page = page
            self.query = query
        }
    }

    public typealias Response = Stripe.SearchPage<Stripe.PaymentIntents.PaymentIntent>
}

// POST /v1/payment_intents/{intent}
extension Stripe.PaymentIntents.PaymentIntent.Update {
    public struct Request: Codable, Hashable, Sendable {
        /// The list of payment method types allowed for use with this payment.
        public var allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]?
        /// Amount intended to be collected by this PaymentIntent.
        public var amount: Int?
        /// Provides industry-specific information about the amount.
        public var amountDetails: Stripe.Clearable<AmountDetails>?
        /// The amount of the application fee (if any) that will be requested to be applied to the payment and transferred to the.
        public var applicationFeeAmount: Stripe.Clearable<Int>?
        /// Controls when the funds will be captured from the customer's account.
        public var captureMethod: CaptureMethod?
        /// Three-letter ISO currency code, in lowercase.
        public var currency: Stripe.Currency?
        /// ID of the Customer this PaymentIntent belongs to, if one exists.
        public var customer: String?
        /// ID of the Account representing the customer that this PaymentIntent belongs to, if one exists.
        public var customerAccount: String?
        /// An arbitrary string attached to the object.
        public var description: String?
        /// The list of payment method types to exclude from use with this payment.
        public var excludedPaymentMethodTypes: Stripe.Clearable<[ExcludedPaymentMethodTypes]>?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?
        /// Automations to be run during the PaymentIntent lifecycle.
        public var hooks: Hooks?
        /// Set of key-value pairs that you can attach to an object.
        public var metadata: Stripe.Clearable<[String: String]>?
        /// Provides industry-specific information about the charge.
        public var paymentDetails: Stripe.Clearable<PaymentDetails>?
        /// The ID of a PaymentMethod to attach to this PaymentIntent.
        public var paymentMethod: String?
        /// The ID of the payment method configuration to use with this PaymentIntent.
        public var paymentMethodConfiguration: String?
        /// If provided, this hash will be used to create a PaymentMethod.
        public var paymentMethodData: PaymentMethodData?
        /// Payment-method-specific configuration for this PaymentIntent.
        public var paymentMethodOptions: PaymentMethodOptions?
        /// Email address that the receipt for the resulting payment will be sent to.
        public var receiptEmail: String?
        /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
        public var setupFutureUsage: SetupFutureUsage?
        /// Shipping information for this PaymentIntent.
        public var shipping: Stripe.Clearable<Shipping>?
        /// Text that appears on the customer's statement as the statement descriptor for a non-card charge.
        public var statementDescriptor: String?
        /// Provides information about a card charge.
        public var statementDescriptorSuffix: String?
        /// Use this parameter to automatically create a Transfer when the payment succeeds.
        public var transferData: TransferData?
        /// A string that identifies the resulting payment as part of a group.
        public var transferGroup: String?

        public init(
            allowedPaymentMethodTypes: [AllowedPaymentMethodTypes]? = nil,
            amount: Int? = nil,
            amountDetails: Stripe.Clearable<AmountDetails>? = nil,
            applicationFeeAmount: Stripe.Clearable<Int>? = nil,
            captureMethod: CaptureMethod? = nil,
            currency: Stripe.Currency? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            excludedPaymentMethodTypes: Stripe.Clearable<[ExcludedPaymentMethodTypes]>? = nil,
            expand: [String]? = nil,
            hooks: Hooks? = nil,
            metadata: Stripe.Clearable<[String: String]>? = nil,
            paymentDetails: Stripe.Clearable<PaymentDetails>? = nil,
            paymentMethod: String? = nil,
            paymentMethodConfiguration: String? = nil,
            paymentMethodData: PaymentMethodData? = nil,
            paymentMethodOptions: PaymentMethodOptions? = nil,
            receiptEmail: String? = nil,
            setupFutureUsage: SetupFutureUsage? = nil,
            shipping: Stripe.Clearable<Shipping>? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: TransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amount = amount
            self.amountDetails = amountDetails
            self.applicationFeeAmount = applicationFeeAmount
            self.captureMethod = captureMethod
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.expand = expand
            self.hooks = hooks
            self.metadata = metadata
            self.paymentDetails = paymentDetails
            self.paymentMethod = paymentMethod
            self.paymentMethodConfiguration = paymentMethodConfiguration
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.receiptEmail = receiptEmail
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
        }

        public enum AllowedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case acssDebit = "acss_debit"
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case amazonPay = "amazon_pay"
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case bokuPromptpay = "boku_promptpay"
            case boleto
            case capchasePay = "capchase_pay"
            case card
            case cardPresent = "card_present"
            case cashapp
            case checkScan = "check_scan"
            case clickToPay = "click_to_pay"
            case crypto
            case customerBalance = "customer_balance"
            case demoPay = "demo_pay"
            case duitnow
            case dummyAuthPush = "dummy_auth_push"
            case dummyPassthroughCard = "dummy_passthrough_card"
            case edenred
            case eps
            case fpx
            case gcash
            case getbalance
            case giftCard = "gift_card"
            case giropay
            case gopay
            case grabpay
            case idBankTransfer = "id_bank_transfer"
            case ideal
            case interacPresent = "interac_present"
            case kakaoPay = "kakao_pay"
            case klarna
            case knet
            case konbini
            case krCard = "kr_card"
            case krMarket = "kr_market"
            case kriya
            case link
            case mbWay = "mb_way"
            case mobilepay
            case momo
            case mondu
            case multibanco
            case naverPay = "naver_pay"
            case netbanking
            case ngBank = "ng_bank"
            case ngBankTransfer = "ng_bank_transfer"
            case ngCard = "ng_card"
            case ngMarket = "ng_market"
            case ngUssd = "ng_ussd"
            case ngWallet = "ng_wallet"
            case nzBankAccount = "nz_bank_account"
            case octopus
            case oxxo
            case p24
            case paperCheck = "paper_check"
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case qris
            case rechnung
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case shopPay = "shop_pay"
            case shopeepay
            case sofort
            case southKoreaMarket = "south_korea_market"
            case stripeBalance = "stripe_balance"
            case sunbit
            case swish
            case tamara
            case testPay = "test_pay"
            case touchNGo = "touch_n_go"
            case truemoney
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case usCashVoucher = "us_cash_voucher"
            case vipps
            case wechatPay = "wechat_pay"
            case wero
            case zip
        }

        public enum CaptureMethod: String, Codable, Hashable, Sendable {
            case automatic
            case automaticAsync = "automatic_async"
            case manual
        }

        public enum ExcludedPaymentMethodTypes: String, Codable, Hashable, Sendable {
            case acssDebit = "acss_debit"
            case affirm
            case afterpayClearpay = "afterpay_clearpay"
            case alipay
            case alma
            case amazonPay = "amazon_pay"
            case auBecsDebit = "au_becs_debit"
            case bacsDebit = "bacs_debit"
            case bancontact
            case billie
            case bizum
            case blik
            case boleto
            case card
            case cashapp
            case crypto
            case customerBalance = "customer_balance"
            case eps
            case fpx
            case giropay
            case grabpay
            case ideal
            case kakaoPay = "kakao_pay"
            case klarna
            case konbini
            case krCard = "kr_card"
            case mbWay = "mb_way"
            case mobilepay
            case multibanco
            case naverPay = "naver_pay"
            case nzBankAccount = "nz_bank_account"
            case oxxo
            case p24
            case payByBank = "pay_by_bank"
            case payco
            case paynow
            case paypal
            case paypay
            case payto
            case pix
            case promptpay
            case revolutPay = "revolut_pay"
            case samsungPay = "samsung_pay"
            case satispay
            case scalapay
            case sepaDebit = "sepa_debit"
            case sequra
            case sofort
            case sunbit
            case swish
            case twint
            case upi
            case usBankAccount = "us_bank_account"
            case wechatPay = "wechat_pay"
            case zip
        }

        public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
            case value = ""
            case offSession = "off_session"
            case onSession = "on_session"
        }

        public struct AmountDetails: Codable, Hashable, Sendable {
            /// The total discount applied on the transaction represented in the smallest currency unit.
            public var discountAmount: Stripe.Clearable<Int>?
            /// Set to `false` to return arithmetic validation errors in the response without failing the request.
            public var enforceArithmeticValidation: Bool?
            /// A list of line items, each containing information about a product in the PaymentIntent.
            public var lineItems: Stripe.Clearable<[LineItems]>?
            /// Contains information about the shipping portion of the amount.
            public var shipping: Stripe.Clearable<Shipping>?
            /// Contains information about the tax portion of the amount.
            public var tax: Stripe.Clearable<Tax>?

            public init(
                discountAmount: Stripe.Clearable<Int>? = nil,
                enforceArithmeticValidation: Bool? = nil,
                lineItems: Stripe.Clearable<[LineItems]>? = nil,
                shipping: Stripe.Clearable<Shipping>? = nil,
                tax: Stripe.Clearable<Tax>? = nil
            ) {
                self.discountAmount = discountAmount
                self.enforceArithmeticValidation = enforceArithmeticValidation
                self.lineItems = lineItems
                self.shipping = shipping
                self.tax = tax
            }

            public struct LineItems: Codable, Hashable, Sendable {
                /// The discount applied on this line item represented in the smallest currency unit.
                public var discountAmount: Int?
                /// Payment method-specific information for line items.
                public var paymentMethodOptions: PaymentMethodOptions?
                /// The product code of the line item, such as an SKU.
                public var productCode: String?
                /// The product name of the line item.
                public var productName: String
                /// The quantity of items.
                public var quantity: Int
                /// Contains information about the tax on the item.
                public var tax: Tax?
                /// The unit cost of the line item represented in the smallest currency unit.
                public var unitCost: Int
                /// A unit of measure for the line item, such as gallons, feet, meters, etc.
                public var unitOfMeasure: String?

                public init(
                    discountAmount: Int? = nil,
                    paymentMethodOptions: PaymentMethodOptions? = nil,
                    productCode: String? = nil,
                    productName: String,
                    quantity: Int,
                    tax: Tax? = nil,
                    unitCost: Int,
                    unitOfMeasure: String? = nil
                ) {
                    self.discountAmount = discountAmount
                    self.paymentMethodOptions = paymentMethodOptions
                    self.productCode = productCode
                    self.productName = productName
                    self.quantity = quantity
                    self.tax = tax
                    self.unitCost = unitCost
                    self.unitOfMeasure = unitOfMeasure
                }

                /// Payment method-specific information for line items.
                public struct PaymentMethodOptions: Codable, Hashable, Sendable {
                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public var card: Card?
                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public var cardPresent: CardPresent?
                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public var klarna: Klarna?
                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public var paypal: Paypal?

                    public init(
                        card: Card? = nil,
                        cardPresent: CardPresent? = nil,
                        klarna: Klarna? = nil,
                        paypal: Paypal? = nil
                    ) {
                        self.card = card
                        self.cardPresent = cardPresent
                        self.klarna = klarna
                        self.paypal = paypal
                    }

                    /// This sub-hash contains line item details that are specific to the `card` payment method.
                    public struct Card: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `card_present` payment method.
                    public struct CardPresent: Codable, Hashable, Sendable {
                        /// Identifier that categorizes the items being purchased using a standardized commodity scheme such as (but not limited.
                        public var commodityCode: String?

                        public init(
                            commodityCode: String? = nil
                        ) {
                            self.commodityCode = commodityCode
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `klarna` payment method.
                    public struct Klarna: Codable, Hashable, Sendable {
                        /// URL to an image for the product.
                        public var imageUrl: String?
                        /// URL to the product page.
                        public var productUrl: String?
                        /// Unique reference for this line item to correlate it with your system’s internal records.
                        public var reference: String?
                        /// Reference for the subscription this line item is for.
                        public var subscriptionReference: String?

                        public init(
                            imageUrl: String? = nil,
                            productUrl: String? = nil,
                            reference: String? = nil,
                            subscriptionReference: String? = nil
                        ) {
                            self.imageUrl = imageUrl
                            self.productUrl = productUrl
                            self.reference = reference
                            self.subscriptionReference = subscriptionReference
                        }
                    }

                    /// This sub-hash contains line item details that are specific to the `paypal` payment method.
                    public struct Paypal: Codable, Hashable, Sendable {
                        /// Type of the line item.
                        public var category: Category?
                        /// Description of the line item.
                        public var description: String?
                        /// The Stripe account ID of the connected account that sells the item.
                        public var soldBy: String?

                        public init(
                            category: Category? = nil,
                            description: String? = nil,
                            soldBy: String? = nil
                        ) {
                            self.category = category
                            self.description = description
                            self.soldBy = soldBy
                        }

                        public enum Category: String, Codable, Hashable, Sendable {
                            case digitalGoods = "digital_goods"
                            case donation
                            case physicalGoods = "physical_goods"
                        }
                    }
                }

                /// Contains information about the tax on the item.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The total amount of tax on a single line item represented in the smallest currency unit.
                    public var totalTaxAmount: Int

                    public init(
                        totalTaxAmount: Int
                    ) {
                        self.totalTaxAmount = totalTaxAmount
                    }
                }
            }

            public struct Shipping: Codable, Hashable, Sendable {
                /// If a physical good is being shipped, the cost of shipping represented in the smallest currency unit.
                public var amount: Stripe.Clearable<Int>?
                /// If a physical good is being shipped, the postal code of where it is being shipped from.
                public var fromPostalCode: String?
                /// If a physical good is being shipped, the postal code of where it is being shipped to.
                public var toPostalCode: String?

                public init(
                    amount: Stripe.Clearable<Int>? = nil,
                    fromPostalCode: String? = nil,
                    toPostalCode: String? = nil
                ) {
                    self.amount = amount
                    self.fromPostalCode = fromPostalCode
                    self.toPostalCode = toPostalCode
                }
            }

            public struct Tax: Codable, Hashable, Sendable {
                /// The total amount of tax on the transaction represented in the smallest currency unit.
                public var totalTaxAmount: Int

                public init(
                    totalTaxAmount: Int
                ) {
                    self.totalTaxAmount = totalTaxAmount
                }
            }
        }

        /// Automations to be run during the PaymentIntent lifecycle.
        public struct Hooks: Codable, Hashable, Sendable {
            /// Arguments passed in automations.
            public var inputs: Inputs?

            public init(
                inputs: Inputs? = nil
            ) {
                self.inputs = inputs
            }

            /// Arguments passed in automations.
            public struct Inputs: Codable, Hashable, Sendable {
                /// Tax arguments for automations.
                public var tax: Tax?

                public init(
                    tax: Tax? = nil
                ) {
                    self.tax = tax
                }

                /// Tax arguments for automations.
                public struct Tax: Codable, Hashable, Sendable {
                    /// The TaxCalculation id.
                    public var calculation: String

                    public init(
                        calculation: String
                    ) {
                        self.calculation = calculation
                    }
                }
            }
        }

        public struct PaymentDetails: Codable, Hashable, Sendable {
            /// Car rental data for this PaymentIntent.
            public var carRentalData: Stripe.Clearable<[CarRentalData]>?
            /// A unique value to identify the customer.
            public var customerReference: String?
            /// Lodging data for this PaymentIntent.
            public var lodgingData: Stripe.Clearable<[LodgingData]>?
            /// A unique value assigned by the business to identify the transaction.
            public var orderReference: String?

            public init(
                carRentalData: Stripe.Clearable<[CarRentalData]>? = nil,
                customerReference: String? = nil,
                lodgingData: Stripe.Clearable<[LodgingData]>? = nil,
                orderReference: String? = nil
            ) {
                self.carRentalData = carRentalData
                self.customerReference = customerReference
                self.lodgingData = lodgingData
                self.orderReference = orderReference
            }

            public struct CarRentalData: Codable, Hashable, Sendable {
                /// Affiliate (such as travel agency) details for the rental.
                public var affiliate: Affiliate?
                /// Booking confirmation number for the car rental.
                public var bookingNumber: String?
                /// Name of the car rental company.
                public var carrierName: String?
                /// Customer service phone number for the car rental company.
                public var customerServicePhoneNumber: String?
                /// Number of days the car is being rented.
                public var daysRented: Int?
                /// Distance details for the rental.
                public var distance: Distance?
                /// List of drivers for the rental.
                public var drivers: [Drivers]?
                /// Drop-off location details.
                public var dropOff: DropOff
                /// Insurance details for the rental.
                public var insurances: [Insurances]?
                /// Indicates if the customer was a no-show.
                public var noShowIndicator: Bool?
                /// Pickup location details.
                public var pickup: Pickup
                /// Name of the person renting the vehicle.
                public var renterName: String?
                /// Total cost breakdown for the rental.
                public var total: Total
                /// Vehicle details for the rental.
                public var vehicle: Vehicle?

                public init(
                    affiliate: Affiliate? = nil,
                    bookingNumber: String? = nil,
                    carrierName: String? = nil,
                    customerServicePhoneNumber: String? = nil,
                    daysRented: Int? = nil,
                    distance: Distance? = nil,
                    drivers: [Drivers]? = nil,
                    dropOff: DropOff,
                    insurances: [Insurances]? = nil,
                    noShowIndicator: Bool? = nil,
                    pickup: Pickup,
                    renterName: String? = nil,
                    total: Total,
                    vehicle: Vehicle? = nil
                ) {
                    self.affiliate = affiliate
                    self.bookingNumber = bookingNumber
                    self.carrierName = carrierName
                    self.customerServicePhoneNumber = customerServicePhoneNumber
                    self.daysRented = daysRented
                    self.distance = distance
                    self.drivers = drivers
                    self.dropOff = dropOff
                    self.insurances = insurances
                    self.noShowIndicator = noShowIndicator
                    self.pickup = pickup
                    self.renterName = renterName
                    self.total = total
                    self.vehicle = vehicle
                }

                /// Affiliate (such as travel agency) details for the rental.
                public struct Affiliate: Codable, Hashable, Sendable {
                    /// Affiliate partner code.
                    public var code: String?
                    /// Name of affiliate partner.
                    public var name: String?

                    public init(
                        code: String? = nil,
                        name: String? = nil
                    ) {
                        self.code = code
                        self.name = name
                    }
                }

                /// Distance details for the rental.
                public struct Distance: Codable, Hashable, Sendable {
                    /// Distance traveled.
                    public var amount: Int
                    /// Unit of measurement for the distance traveled.
                    public var unit: Unit

                    public init(
                        amount: Int,
                        unit: Unit
                    ) {
                        self.amount = amount
                        self.unit = unit
                    }

                    public enum Unit: String, Codable, Hashable, Sendable {
                        case kilometers
                        case miles
                    }
                }

                public struct Drivers: Codable, Hashable, Sendable {
                    /// Driver's date of birth.
                    public var dateOfBirth: DateOfBirth?
                    /// Driver's identification number.
                    public var driverIdentificationNumber: String?
                    /// Driver's tax number.
                    public var driverTaxNumber: String?
                    /// Driver's full name.
                    public var name: String

                    public init(
                        dateOfBirth: DateOfBirth? = nil,
                        driverIdentificationNumber: String? = nil,
                        driverTaxNumber: String? = nil,
                        name: String
                    ) {
                        self.dateOfBirth = dateOfBirth
                        self.driverIdentificationNumber = driverIdentificationNumber
                        self.driverTaxNumber = driverTaxNumber
                        self.name = name
                    }

                    /// Driver's date of birth.
                    public struct DateOfBirth: Codable, Hashable, Sendable {
                        /// Day of birth (1-31).
                        public var day: Int
                        /// Month of birth (1-12).
                        public var month: Int
                        /// Year of birth (must be greater than 1900).
                        public var year: Int

                        public init(
                            day: Int,
                            month: Int,
                            year: Int
                        ) {
                            self.day = day
                            self.month = month
                            self.year = year
                        }
                    }
                }

                /// Drop-off location details.
                public struct DropOff: Codable, Hashable, Sendable {
                    /// Address of the rental location.
                    public var address: Address
                    /// Location name.
                    public var locationName: String?
                    /// Timestamp for the location.
                    public var time: Date

                    public init(
                        address: Address,
                        locationName: String? = nil,
                        time: Date
                    ) {
                        self.address = address
                        self.locationName = locationName
                        self.time = time
                    }

                    /// Address of the rental location.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                public struct Insurances: Codable, Hashable, Sendable {
                    /// Amount of the insurance coverage in cents.
                    public var amount: Int
                    /// Currency of the insurance amount.
                    public var currency: Stripe.Currency?
                    /// Name of the insurance company.
                    public var insuranceCompanyName: String?
                    /// Type of insurance coverage.
                    public var insuranceType: InsuranceType

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        insuranceCompanyName: String? = nil,
                        insuranceType: InsuranceType
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.insuranceCompanyName = insuranceCompanyName
                        self.insuranceType = insuranceType
                    }

                    public enum InsuranceType: String, Codable, Hashable, Sendable {
                        case liabilitySupplement = "liability_supplement"
                        case lossDamageWaiver = "loss_damage_waiver"
                        case other
                        case partialDamageWaiver = "partial_damage_waiver"
                        case personalAccident = "personal_accident"
                        case personalEffects = "personal_effects"
                    }
                }

                /// Pickup location details.
                public struct Pickup: Codable, Hashable, Sendable {
                    /// Address of the rental location.
                    public var address: Address
                    /// Location name.
                    public var locationName: String?
                    /// Timestamp for the location.
                    public var time: Date

                    public init(
                        address: Address,
                        locationName: String? = nil,
                        time: Date
                    ) {
                        self.address = address
                        self.locationName = locationName
                        self.time = time
                    }

                    /// Address of the rental location.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                /// Total cost breakdown for the rental.
                public struct Total: Codable, Hashable, Sendable {
                    /// Total amount in cents.
                    public var amount: Int
                    /// Currency of the amount.
                    public var currency: Stripe.Currency?
                    /// Discount details for the rental.
                    public var discounts: Discounts?
                    /// Additional charges for the rental.
                    public var extraCharges: [ExtraCharges]?
                    /// Rate per unit for the rental.
                    public var ratePerUnit: Int?
                    /// Unit of measurement for the rate.
                    public var rateUnit: RateUnit?
                    /// Tax breakdown for the rental.
                    public var tax: Tax?

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        discounts: Discounts? = nil,
                        extraCharges: [ExtraCharges]? = nil,
                        ratePerUnit: Int? = nil,
                        rateUnit: RateUnit? = nil,
                        tax: Tax? = nil
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.discounts = discounts
                        self.extraCharges = extraCharges
                        self.ratePerUnit = ratePerUnit
                        self.rateUnit = rateUnit
                        self.tax = tax
                    }

                    public enum RateUnit: String, Codable, Hashable, Sendable {
                        case days
                        case kilometers
                        case miles
                        case months
                        case weeks
                    }

                    /// Discount details for the rental.
                    public struct Discounts: Codable, Hashable, Sendable {
                        /// Corporate client discount code.
                        public var corporateClientCode: String?
                        /// Coupon code applied to the rental.
                        public var coupon: String?
                        /// Maximum number of free miles or kilometers included.
                        public var maximumFreeMilesOrKilometers: Int?

                        public init(
                            corporateClientCode: String? = nil,
                            coupon: String? = nil,
                            maximumFreeMilesOrKilometers: Int? = nil
                        ) {
                            self.corporateClientCode = corporateClientCode
                            self.coupon = coupon
                            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
                        }
                    }

                    public struct ExtraCharges: Codable, Hashable, Sendable {
                        /// Amount of the extra charge in cents.
                        public var amount: Int
                        /// Type of extra charge.
                        public var `type`: Type

                        public init(
                            amount: Int,
                            `type`: Type
                        ) {
                            self.amount = amount
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case extraMileage = "extra_mileage"
                            case gas
                            case gps
                            case lateCharge = "late_charge"
                            case oneWayDropOff = "one_way_drop_off"
                            case other
                            case parking
                            case phone
                            case regularMileage = "regular_mileage"
                            case towing
                        }
                    }

                    /// Tax breakdown for the rental.
                    public struct Tax: Codable, Hashable, Sendable {
                        /// Indicates if the transaction is tax exempt.
                        public var taxExemptIndicator: Bool?
                        /// Array of tax details.
                        public var taxItems: [TaxItems]?

                        public init(
                            taxExemptIndicator: Bool? = nil,
                            taxItems: [TaxItems]? = nil
                        ) {
                            self.taxExemptIndicator = taxExemptIndicator
                            self.taxItems = taxItems
                        }

                        public struct TaxItems: Codable, Hashable, Sendable {
                            /// Tax amount.
                            public var amount: Int?
                            /// Tax rate applied.
                            public var rate: Int?
                            /// Type of tax applied.
                            public var `type`: String?

                            public init(
                                amount: Int? = nil,
                                rate: Int? = nil,
                                `type`: String? = nil
                            ) {
                                self.amount = amount
                                self.rate = rate
                                self.`type` = `type`
                            }
                        }
                    }
                }

                /// Vehicle details for the rental.
                public struct Vehicle: Codable, Hashable, Sendable {
                    /// Make of the rental vehicle.
                    public var make: String?
                    /// Model of the rental vehicle.
                    public var model: String?
                    /// Odometer reading at the time of rental.
                    public var odometer: Int?
                    /// Type of the rental vehicle.
                    public var `type`: Type?
                    /// Class of the rental vehicle.
                    public var vehicleClass: VehicleClass?
                    /// Vehicle identification number (VIN).
                    public var vehicleIdentificationNumber: String?

                    public init(
                        make: String? = nil,
                        model: String? = nil,
                        odometer: Int? = nil,
                        `type`: Type? = nil,
                        vehicleClass: VehicleClass? = nil,
                        vehicleIdentificationNumber: String? = nil
                    ) {
                        self.make = make
                        self.model = model
                        self.odometer = odometer
                        self.`type` = `type`
                        self.vehicleClass = vehicleClass
                        self.vehicleIdentificationNumber = vehicleIdentificationNumber
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case cargoVan = "cargo_van"
                        case compact
                        case economy
                        case exotic
                        case exoticSuv = "exotic_suv"
                        case fifteenPassengerVan = "fifteen_passenger_van"
                        case fourWheelDrive = "four_wheel_drive"
                        case fullSize = "full_size"
                        case intermediate
                        case largeSuv = "large_suv"
                        case largeTruck = "large_truck"
                        case luxury
                        case mediumSuv = "medium_suv"
                        case midsize
                        case mini
                        case minivan
                        case miscellaneous
                        case moped
                        case movingVan = "moving_van"
                        case premium
                        case regular
                        case smallMediumTruck = "small_medium_truck"
                        case smallSuv = "small_suv"
                        case special
                        case standard
                        case stretch
                        case subcompact
                        case taxi
                        case twelveFootTruck = "twelve_foot_truck"
                        case twelvePassengerVan = "twelve_passenger_van"
                        case twentyFootTruck = "twenty_foot_truck"
                        case twentyFourFootTruck = "twenty_four_foot_truck"
                        case twentySixFootTruck = "twenty_six_foot_truck"
                        case unique
                    }

                    public enum VehicleClass: String, Codable, Hashable, Sendable {
                        case business
                        case economy
                        case firstClass = "first_class"
                        case premiumEconomy = "premium_economy"
                    }
                }
            }

            public struct LodgingData: Codable, Hashable, Sendable {
                /// Accommodation details for the lodging.
                public var accommodation: Accommodation?
                /// Affiliate details if applicable.
                public var affiliate: Affiliate?
                /// Booking confirmation number for the lodging.
                public var bookingNumber: String?
                /// Check-in date.
                public var checkinAt: Date
                /// Check-out date.
                public var checkoutAt: Date
                /// Customer service phone number for the lodging company.
                public var customerServicePhoneNumber: String?
                /// Whether the lodging is compliant with any hotel fire safety regulations.
                public var fireSafetyActComplianceIndicator: Bool?
                /// List of guests for the lodging.
                public var guests: [Guests]?
                /// Host details for the lodging.
                public var host: Host?
                /// List of insurances for the lodging.
                public var insurances: [Insurances]?
                /// Whether the renter is a no-show.
                public var noShowIndicator: Bool?
                /// Renter ID number for the lodging.
                public var renterIdNumber: String?
                /// Renter name for the lodging.
                public var renterName: String?
                /// Total details for the lodging.
                public var total: Total

                public init(
                    accommodation: Accommodation? = nil,
                    affiliate: Affiliate? = nil,
                    bookingNumber: String? = nil,
                    checkinAt: Date,
                    checkoutAt: Date,
                    customerServicePhoneNumber: String? = nil,
                    fireSafetyActComplianceIndicator: Bool? = nil,
                    guests: [Guests]? = nil,
                    host: Host? = nil,
                    insurances: [Insurances]? = nil,
                    noShowIndicator: Bool? = nil,
                    renterIdNumber: String? = nil,
                    renterName: String? = nil,
                    total: Total
                ) {
                    self.accommodation = accommodation
                    self.affiliate = affiliate
                    self.bookingNumber = bookingNumber
                    self.checkinAt = checkinAt
                    self.checkoutAt = checkoutAt
                    self.customerServicePhoneNumber = customerServicePhoneNumber
                    self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
                    self.guests = guests
                    self.host = host
                    self.insurances = insurances
                    self.noShowIndicator = noShowIndicator
                    self.renterIdNumber = renterIdNumber
                    self.renterName = renterName
                    self.total = total
                }

                /// Accommodation details for the lodging.
                public struct Accommodation: Codable, Hashable, Sendable {
                    /// Type of accommodation.
                    public var accommodationType: AccommodationType?
                    /// Bed type.
                    public var bedType: String?
                    /// Daily accommodation rate in cents.
                    public var dailyRateAmount: Int?
                    /// Number of nights.
                    public var nights: Int?
                    /// Number of rooms, cabanas, apartments, and so on.
                    public var numberOfRooms: Int?
                    /// Rate type.
                    public var rateType: String?
                    /// Whether smoking is allowed.
                    public var smokingIndicator: Bool?

                    public init(
                        accommodationType: AccommodationType? = nil,
                        bedType: String? = nil,
                        dailyRateAmount: Int? = nil,
                        nights: Int? = nil,
                        numberOfRooms: Int? = nil,
                        rateType: String? = nil,
                        smokingIndicator: Bool? = nil
                    ) {
                        self.accommodationType = accommodationType
                        self.bedType = bedType
                        self.dailyRateAmount = dailyRateAmount
                        self.nights = nights
                        self.numberOfRooms = numberOfRooms
                        self.rateType = rateType
                        self.smokingIndicator = smokingIndicator
                    }

                    public enum AccommodationType: String, Codable, Hashable, Sendable {
                        case apartment
                        case cabana
                        case house
                        case penthouse
                        case room
                        case standard
                        case suite
                        case villa
                    }
                }

                /// Affiliate details if applicable.
                public struct Affiliate: Codable, Hashable, Sendable {
                    /// Affiliate partner code.
                    public var code: String?
                    /// Affiliate partner name.
                    public var name: String?

                    public init(
                        code: String? = nil,
                        name: String? = nil
                    ) {
                        self.code = code
                        self.name = name
                    }
                }

                public struct Guests: Codable, Hashable, Sendable {
                    /// Guest's full name.
                    public var name: String

                    public init(
                        name: String
                    ) {
                        self.name = name
                    }
                }

                /// Host details for the lodging.
                public struct Host: Codable, Hashable, Sendable {
                    /// Address of the host.
                    public var address: Address?
                    /// Host's country of domicile.
                    public var countryOfDomicile: String?
                    /// Reference number for the host.
                    public var hostReference: String?
                    /// Type of host.
                    public var hostType: HostType?
                    /// Name of the lodging property or host.
                    public var name: String?
                    /// Total number of reservations for the host.
                    public var numberOfReservations: Int?
                    /// Property phone number.
                    public var propertyPhoneNumber: String?
                    /// Host's registration date.
                    public var registeredAt: Date?

                    public init(
                        address: Address? = nil,
                        countryOfDomicile: String? = nil,
                        hostReference: String? = nil,
                        hostType: HostType? = nil,
                        name: String? = nil,
                        numberOfReservations: Int? = nil,
                        propertyPhoneNumber: String? = nil,
                        registeredAt: Date? = nil
                    ) {
                        self.address = address
                        self.countryOfDomicile = countryOfDomicile
                        self.hostReference = hostReference
                        self.hostType = hostType
                        self.name = name
                        self.numberOfReservations = numberOfReservations
                        self.propertyPhoneNumber = propertyPhoneNumber
                        self.registeredAt = registeredAt
                    }

                    public enum HostType: String, Codable, Hashable, Sendable {
                        case hostel
                        case hotel
                        case owner
                        case rentalAgency = "rental_agency"
                    }

                    /// Address of the host.
                    public struct Address: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String
                        /// Two-letter country code (ISO 3166-1 alpha-2).
                        public var country: String
                        /// Address line 1, such as the street, PO Box, or company name.
                        public var line1: String
                        /// Address line 2, such as the apartment, suite, unit, or building.
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String
                        /// State, county, province, or region (ISO 3166-2).
                        public var state: String?

                        public init(
                            city: String,
                            country: String,
                            line1: String,
                            line2: String? = nil,
                            postalCode: String,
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

                public struct Insurances: Codable, Hashable, Sendable {
                    /// Price of the insurance coverage in cents.
                    public var amount: Int
                    /// Currency of the insurance amount.
                    public var currency: Stripe.Currency?
                    /// Name of the insurance company.
                    public var insuranceCompanyName: String?
                    /// Type of insurance coverage.
                    public var insuranceType: InsuranceType

                    public init(
                        amount: Int,
                        currency: Stripe.Currency? = nil,
                        insuranceCompanyName: String? = nil,
                        insuranceType: InsuranceType
                    ) {
                        self.amount = amount
                        self.currency = currency
                        self.insuranceCompanyName = insuranceCompanyName
                        self.insuranceType = insuranceType
                    }

                    public enum InsuranceType: String, Codable, Hashable, Sendable {
                        case bankruptcy
                        case cancelation
                        case emergency
                        case medical
                    }
                }

                /// Total details for the lodging.
                public struct Total: Codable, Hashable, Sendable {
                    /// Total price of the lodging reservation in cents.
                    public var amount: Int
                    /// Cash advances in cents.
                    public var cashAdvances: Int?
                    /// Currency of the total amount.
                    public var currency: Stripe.Currency?
                    /// Discount details for the lodging.
                    public var discounts: Discounts?
                    /// Additional charges for the lodging.
                    public var extraCharges: [ExtraCharges]?
                    /// Prepaid amount in cents.
                    public var prepaidAmount: Int?
                    /// Tax breakdown for the lodging reservation.
                    public var tax: Tax?

                    public init(
                        amount: Int,
                        cashAdvances: Int? = nil,
                        currency: Stripe.Currency? = nil,
                        discounts: Discounts? = nil,
                        extraCharges: [ExtraCharges]? = nil,
                        prepaidAmount: Int? = nil,
                        tax: Tax? = nil
                    ) {
                        self.amount = amount
                        self.cashAdvances = cashAdvances
                        self.currency = currency
                        self.discounts = discounts
                        self.extraCharges = extraCharges
                        self.prepaidAmount = prepaidAmount
                        self.tax = tax
                    }

                    /// Discount details for the lodging.
                    public struct Discounts: Codable, Hashable, Sendable {
                        /// Corporate client discount code.
                        public var corporateClientCode: String?
                        /// Coupon code.
                        public var coupon: String?

                        public init(
                            corporateClientCode: String? = nil,
                            coupon: String? = nil
                        ) {
                            self.corporateClientCode = corporateClientCode
                            self.coupon = coupon
                        }
                    }

                    public struct ExtraCharges: Codable, Hashable, Sendable {
                        /// Amount of the extra charge in cents.
                        public var amount: Int?
                        /// Type of extra charge.
                        public var `type`: Type?

                        public init(
                            amount: Int? = nil,
                            `type`: Type? = nil
                        ) {
                            self.amount = amount
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case giftShop = "gift_shop"
                            case laundry
                            case miniBar = "mini_bar"
                            case other
                            case phone
                            case restaurant
                        }
                    }

                    /// Tax breakdown for the lodging reservation.
                    public struct Tax: Codable, Hashable, Sendable {
                        /// Indicates whether the transaction is tax exempt.
                        public var taxExemptIndicator: Bool?
                        /// Tax details.
                        public var taxItems: [TaxItems]?

                        public init(
                            taxExemptIndicator: Bool? = nil,
                            taxItems: [TaxItems]? = nil
                        ) {
                            self.taxExemptIndicator = taxExemptIndicator
                            self.taxItems = taxItems
                        }

                        public struct TaxItems: Codable, Hashable, Sendable {
                            /// Tax amount in cents.
                            public var amount: Int?
                            /// Tax rate.
                            public var rate: Int?
                            /// Type of tax applied.
                            public var `type`: String?

                            public init(
                                amount: Int? = nil,
                                rate: Int? = nil,
                                `type`: String? = nil
                            ) {
                                self.amount = amount
                                self.rate = rate
                                self.`type` = `type`
                            }
                        }
                    }
                }
            }
        }

        /// If provided, this hash will be used to create a PaymentMethod.
        public struct PaymentMethodData: Codable, Hashable, Sendable {
            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public var acssDebit: AcssDebit?
            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public var affirm: Affirm?
            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public var afterpayClearpay: AfterpayClearpay?
            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public var alipay: Alipay?
            /// This field indicates whether this payment method can be shown again to its customer in a checkout flow.
            public var allowRedisplay: AllowRedisplay?
            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public var alma: Alma?
            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public var amazonPay: AmazonPay?
            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public var auBecsDebit: AuBecsDebit?
            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public var bacsDebit: BacsDebit?
            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public var bancontact: Bancontact?
            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public var billie: Billie?
            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public var billingDetails: BillingDetails?
            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public var bizum: Bizum?
            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public var blik: Blik?
            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public var boleto: Boleto?
            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public var cashapp: Cashapp?
            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public var crypto: Crypto?
            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public var customerBalance: CustomerBalance?
            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public var eps: Eps?
            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public var fpx: Fpx?
            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public var giropay: Giropay?
            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public var grabpay: Grabpay?
            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public var ideal: Ideal?
            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public var interacPresent: InteracPresent?
            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public var kakaoPay: KakaoPay?
            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public var klarna: Klarna?
            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public var konbini: Konbini?
            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public var krCard: KrCard?
            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public var link: Link?
            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public var mbWay: MbWay?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: [String: String]?
            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public var mobilepay: Mobilepay?
            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public var multibanco: Multibanco?
            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public var naverPay: NaverPay?
            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public var nzBankAccount: NzBankAccount?
            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public var oxxo: Oxxo?
            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public var p24: P24?
            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public var payByBank: PayByBank?
            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public var payco: Payco?
            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public var paynow: Paynow?
            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public var paypal: Paypal?
            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public var paypay: Paypay?
            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public var payto: Payto?
            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public var pix: Pix?
            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public var promptpay: Promptpay?
            /// Options to configure Radar.
            public var radarOptions: RadarOptions?
            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public var revolutPay: RevolutPay?
            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public var samsungPay: SamsungPay?
            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public var satispay: Satispay?
            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public var scalapay: Scalapay?
            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public var sepaDebit: SepaDebit?
            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public var sequra: Sequra?
            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public var sofort: Sofort?
            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public var sunbit: Sunbit?
            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public var swish: Swish?
            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public var twint: Twint?
            /// The type of the PaymentMethod.
            public var `type`: Type
            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public var upi: Upi?
            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public var usBankAccount: UsBankAccount?
            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public var wechatPay: WechatPay?
            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public var zip: Zip?

            public init(
                acssDebit: AcssDebit? = nil,
                affirm: Affirm? = nil,
                afterpayClearpay: AfterpayClearpay? = nil,
                alipay: Alipay? = nil,
                allowRedisplay: AllowRedisplay? = nil,
                alma: Alma? = nil,
                amazonPay: AmazonPay? = nil,
                auBecsDebit: AuBecsDebit? = nil,
                bacsDebit: BacsDebit? = nil,
                bancontact: Bancontact? = nil,
                billie: Billie? = nil,
                billingDetails: BillingDetails? = nil,
                bizum: Bizum? = nil,
                blik: Blik? = nil,
                boleto: Boleto? = nil,
                cashapp: Cashapp? = nil,
                crypto: Crypto? = nil,
                customerBalance: CustomerBalance? = nil,
                eps: Eps? = nil,
                fpx: Fpx? = nil,
                giropay: Giropay? = nil,
                grabpay: Grabpay? = nil,
                ideal: Ideal? = nil,
                interacPresent: InteracPresent? = nil,
                kakaoPay: KakaoPay? = nil,
                klarna: Klarna? = nil,
                konbini: Konbini? = nil,
                krCard: KrCard? = nil,
                link: Link? = nil,
                mbWay: MbWay? = nil,
                metadata: [String: String]? = nil,
                mobilepay: Mobilepay? = nil,
                multibanco: Multibanco? = nil,
                naverPay: NaverPay? = nil,
                nzBankAccount: NzBankAccount? = nil,
                oxxo: Oxxo? = nil,
                p24: P24? = nil,
                payByBank: PayByBank? = nil,
                payco: Payco? = nil,
                paynow: Paynow? = nil,
                paypal: Paypal? = nil,
                paypay: Paypay? = nil,
                payto: Payto? = nil,
                pix: Pix? = nil,
                promptpay: Promptpay? = nil,
                radarOptions: RadarOptions? = nil,
                revolutPay: RevolutPay? = nil,
                samsungPay: SamsungPay? = nil,
                satispay: Satispay? = nil,
                scalapay: Scalapay? = nil,
                sepaDebit: SepaDebit? = nil,
                sequra: Sequra? = nil,
                sofort: Sofort? = nil,
                sunbit: Sunbit? = nil,
                swish: Swish? = nil,
                twint: Twint? = nil,
                `type`: Type,
                upi: Upi? = nil,
                usBankAccount: UsBankAccount? = nil,
                wechatPay: WechatPay? = nil,
                zip: Zip? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.allowRedisplay = allowRedisplay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.billingDetails = billingDetails
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.metadata = metadata
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.radarOptions = radarOptions
                self.revolutPay = revolutPay
                self.samsungPay = samsungPay
                self.satispay = satispay
                self.scalapay = scalapay
                self.sepaDebit = sepaDebit
                self.sequra = sequra
                self.sofort = sofort
                self.sunbit = sunbit
                self.swish = swish
                self.twint = twint
                self.`type` = `type`
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public enum AllowRedisplay: String, Codable, Hashable, Sendable {
                case always
                case limited
                case unspecified
            }

            public enum `Type`: String, Codable, Hashable, Sendable {
                case acssDebit = "acss_debit"
                case affirm
                case afterpayClearpay = "afterpay_clearpay"
                case alipay
                case alma
                case amazonPay = "amazon_pay"
                case auBecsDebit = "au_becs_debit"
                case bacsDebit = "bacs_debit"
                case bancontact
                case billie
                case bizum
                case blik
                case boleto
                case cashapp
                case crypto
                case customerBalance = "customer_balance"
                case eps
                case fpx
                case giropay
                case grabpay
                case ideal
                case kakaoPay = "kakao_pay"
                case klarna
                case konbini
                case krCard = "kr_card"
                case link
                case mbWay = "mb_way"
                case mobilepay
                case multibanco
                case naverPay = "naver_pay"
                case nzBankAccount = "nz_bank_account"
                case oxxo
                case p24
                case payByBank = "pay_by_bank"
                case payco
                case paynow
                case paypal
                case paypay
                case payto
                case pix
                case promptpay
                case revolutPay = "revolut_pay"
                case samsungPay = "samsung_pay"
                case satispay
                case scalapay
                case sepaDebit = "sepa_debit"
                case sequra
                case sofort
                case sunbit
                case swish
                case twint
                case upi
                case usBankAccount = "us_bank_account"
                case wechatPay = "wechat_pay"
                case zip
            }

            /// If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Customer's bank account number.
                public var accountNumber: String
                /// Institution number of the customer's bank.
                public var institutionNumber: String
                /// Transit number of the customer's bank.
                public var transitNumber: String

                public init(
                    accountNumber: String,
                    institutionNumber: String,
                    transitNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.institutionNumber = institutionNumber
                    self.transitNumber = transitNumber
                }
            }

            /// If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
            public struct Affirm: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
            public struct Alipay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
            public struct Alma: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
            public struct AmazonPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String

                public init(
                    accountNumber: String,
                    bsbNumber: String
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                }
            }

            /// If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Account number of the bank account that the funds will be debited from.
                public var accountNumber: String?
                /// Sort code of the bank account.
                public var sortCode: String?

                public init(
                    accountNumber: String? = nil,
                    sortCode: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.sortCode = sortCode
                }
            }

            /// If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
            public struct Bancontact: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
            public struct Billie: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Billing information associated with the PaymentMethod that may be used or required by particular types of payment.
            public struct BillingDetails: Codable, Hashable, Sendable {
                /// Billing address.
                public var address: Stripe.Clearable<Address>?
                /// Email address.
                public var email: String?
                /// Full name.
                public var name: String?
                /// Billing phone number (including extension).
                public var phone: String?
                /// Taxpayer identification number.
                public var taxId: String?

                public init(
                    address: Stripe.Clearable<Address>? = nil,
                    email: String? = nil,
                    name: String? = nil,
                    phone: String? = nil,
                    taxId: String? = nil
                ) {
                    self.address = address
                    self.email = email
                    self.name = name
                    self.phone = phone
                    self.taxId = taxId
                }

                public struct Address: Codable, Hashable, Sendable {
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

            /// If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
            public struct Blik: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
            public struct Boleto: Codable, Hashable, Sendable {
                /// The tax ID of the customer (CPF for individual consumers or CNPJ for businesses consumers).
                public var taxId: String

                public init(
                    taxId: String
                ) {
                    self.taxId = taxId
                }
            }

            /// If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
            public struct Cashapp: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
            public struct Crypto: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
            public struct CustomerBalance: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
            public struct Eps: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case arzteUndApothekerBank = "arzte_und_apotheker_bank"
                    case austrianAnadiBankAg = "austrian_anadi_bank_ag"
                    case bankAustria = "bank_austria"
                    case bankhausCarlSpangler = "bankhaus_carl_spangler"
                    case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
                    case bawagPskAg = "bawag_psk_ag"
                    case bksBankAg = "bks_bank_ag"
                    case brullKallmusBankAg = "brull_kallmus_bank_ag"
                    case btvVierLanderBank = "btv_vier_lander_bank"
                    case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
                    case deutscheBankAg = "deutsche_bank_ag"
                    case dolomitenbank
                    case easybankAg = "easybank_ag"
                    case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
                    case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
                    case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
                    case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
                    case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
                    case hypoTirolBankAg = "hypo_tirol_bank_ag"
                    case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
                    case marchfelderBank = "marchfelder_bank"
                    case oberbankAg = "oberbank_ag"
                    case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
                    case schoellerbankAg = "schoellerbank_ag"
                    case spardaBankWien = "sparda_bank_wien"
                    case volksbankGruppe = "volksbank_gruppe"
                    case volkskreditbankAg = "volkskreditbank_ag"
                    case vrBankBraunau = "vr_bank_braunau"
                }
            }

            /// If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
            public struct Fpx: Codable, Hashable, Sendable {
                /// Account holder type for FPX transaction.
                public var accountHolderType: AccountHolderType?
                /// The customer's bank.
                public var bank: Bank

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    bank: Bank
                ) {
                    self.accountHolderType = accountHolderType
                    self.bank = bank
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case affinBank = "affin_bank"
                    case agrobank
                    case allianceBank = "alliance_bank"
                    case ambank
                    case bankIslam = "bank_islam"
                    case bankMuamalat = "bank_muamalat"
                    case bankOfChina = "bank_of_china"
                    case bankRakyat = "bank_rakyat"
                    case bnpParibas = "bnp_paribas"
                    case bsn
                    case cimb
                    case citibank
                    case deutscheBank = "deutsche_bank"
                    case hongLeongBank = "hong_leong_bank"
                    case hsbc
                    case kfh
                    case maybank2e
                    case maybank2u
                    case mbsbBank = "mbsb_bank"
                    case ocbc
                    case pbEnterprise = "pb_enterprise"
                    case publicBank = "public_bank"
                    case rhb
                    case standardChartered = "standard_chartered"
                    case uob
                }
            }

            /// If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
            public struct Giropay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
            public struct Grabpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
            public struct Ideal: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case abnAmro = "abn_amro"
                    case adyen
                    case asnBank = "asn_bank"
                    case bunq
                    case buut
                    case finom
                    case handelsbanken
                    case ing
                    case knab
                    case mollie
                    case moneyou
                    case n26
                    case nn
                    case rabobank
                    case regiobank
                    case revolut
                    case snsBank = "sns_bank"
                    case triodosBank = "triodos_bank"
                    case vanLanschot = "van_lanschot"
                    case yoursafe
                }
            }

            /// If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
            public struct KakaoPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
            public struct Klarna: Codable, Hashable, Sendable {
                /// Customer's date of birth.
                public var dob: Dob?

                public init(
                    dob: Dob? = nil
                ) {
                    self.dob = dob
                }

                /// Customer's date of birth.
                public struct Dob: Codable, Hashable, Sendable {
                    /// The day of birth, between 1 and 31.
                    public var day: Int
                    /// The month of birth, between 1 and 12.
                    public var month: Int
                    /// The four-digit year of birth.
                    public var year: Int

                    public init(
                        day: Int,
                        month: Int,
                        year: Int
                    ) {
                        self.day = day
                        self.month = month
                        self.year = year
                    }
                }
            }

            /// If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
            public struct Konbini: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
            public struct KrCard: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as.
            public struct Link: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
            public struct MbWay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
            public struct Mobilepay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
            public struct Multibanco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
            public struct NaverPay: Codable, Hashable, Sendable {
                /// Whether to use Naver Pay points or a card to fund this transaction.
                public var funding: Funding?

                public init(
                    funding: Funding? = nil
                ) {
                    self.funding = funding
                }

                public enum Funding: String, Codable, Hashable, Sendable {
                    case card
                    case points
                }
            }

            /// If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// The name on the bank account.
                public var accountHolderName: String?
                /// The account number for the bank account.
                public var accountNumber: String
                /// The numeric code for the bank account's bank.
                public var bankCode: String
                /// The numeric code for the bank account's bank branch.
                public var branchCode: String
                public var reference: String?
                /// The suffix of the bank account number.
                public var suffix: String

                public init(
                    accountHolderName: String? = nil,
                    accountNumber: String,
                    bankCode: String,
                    branchCode: String,
                    reference: String? = nil,
                    suffix: String
                ) {
                    self.accountHolderName = accountHolderName
                    self.accountNumber = accountNumber
                    self.bankCode = bankCode
                    self.branchCode = branchCode
                    self.reference = reference
                    self.suffix = suffix
                }
            }

            /// If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
            public struct Oxxo: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
            public struct P24: Codable, Hashable, Sendable {
                /// The customer's bank.
                public var bank: Bank?

                public init(
                    bank: Bank? = nil
                ) {
                    self.bank = bank
                }

                public enum Bank: String, Codable, Hashable, Sendable {
                    case aliorBank = "alior_bank"
                    case bankMillennium = "bank_millennium"
                    case bankNowyBfgSa = "bank_nowy_bfg_sa"
                    case bankPekaoSa = "bank_pekao_sa"
                    case bankiSpbdzielcze = "banki_spbdzielcze"
                    case blik
                    case bnpParibas = "bnp_paribas"
                    case boz
                    case citiHandlowy = "citi_handlowy"
                    case creditAgricole = "credit_agricole"
                    case envelobank
                    case etransferPocztowy24 = "etransfer_pocztowy24"
                    case getinBank = "getin_bank"
                    case ideabank
                    case ing
                    case inteligo
                    case mbankMtransfer = "mbank_mtransfer"
                    case nestPrzelew = "nest_przelew"
                    case noblePay = "noble_pay"
                    case pbacZIpko = "pbac_z_ipko"
                    case plusBank = "plus_bank"
                    case santanderPrzelew24 = "santander_przelew24"
                    case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
                    case toyotaBank = "toyota_bank"
                    case velobank
                    case volkswagenBank = "volkswagen_bank"
                }
            }

            /// If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
            public struct Payco: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
            public struct Paynow: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
            public struct Paypal: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
            public struct Payto: Codable, Hashable, Sendable {
                /// The account number for the bank account.
                public var accountNumber: String?
                /// Bank-State-Branch number of the bank account.
                public var bsbNumber: String?
                /// The PayID alias for the bank account.
                public var payId: String?

                public init(
                    accountNumber: String? = nil,
                    bsbNumber: String? = nil,
                    payId: String? = nil
                ) {
                    self.accountNumber = accountNumber
                    self.bsbNumber = bsbNumber
                    self.payId = payId
                }
            }

            /// If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
            public struct Pix: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
            public struct Promptpay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// Options to configure Radar.
            public struct RadarOptions: Codable, Hashable, Sendable {
                /// A Radar Session is a snapshot of the browser metadata and device details that help Radar make more accurate.
                public var session: String?

                public init(
                    session: String? = nil
                ) {
                    self.session = session
                }
            }

            /// If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
            public struct RevolutPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
            public struct SamsungPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
            public struct Satispay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
            public struct Scalapay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
            public struct SepaDebit: Codable, Hashable, Sendable {
                /// IBAN of the bank account.
                public var iban: String

                public init(
                    iban: String
                ) {
                    self.iban = iban
                }
            }

            /// If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
            public struct Sequra: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
            public struct Sofort: Codable, Hashable, Sendable {
                /// Two-letter ISO code representing the country the bank account is located in.
                public var country: Country

                public init(
                    country: Country
                ) {
                    self.country = country
                }

                public enum Country: String, Codable, Hashable, Sendable {
                    case AT
                    case BE
                    case DE
                    case ES
                    case IT
                    case NL
                }
            }

            /// If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
            public struct Sunbit: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
            public struct Swish: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
            public struct Twint: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
                public var mandateOptions: MandateOptions?

                public init(
                    mandateOptions: MandateOptions? = nil
                ) {
                    self.mandateOptions = mandateOptions
                }

                /// Configuration options for setting up an eMandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments.
                    public var amount: Int?
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType?
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?

                    public init(
                        amount: Int? = nil,
                        amountType: AmountType? = nil,
                        description: String? = nil,
                        endDate: Date? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }
                }
            }

            /// If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Account holder type: individual or company.
                public var accountHolderType: AccountHolderType?
                /// Account number of the bank account.
                public var accountNumber: String?
                /// Account type: checkings or savings.
                public var accountType: AccountType?
                /// The ID of a Financial Connections Account to use as a payment method.
                public var financialConnectionsAccount: String?
                /// Routing number of the bank account.
                public var routingNumber: String?

                public init(
                    accountHolderType: AccountHolderType? = nil,
                    accountNumber: String? = nil,
                    accountType: AccountType? = nil,
                    financialConnectionsAccount: String? = nil,
                    routingNumber: String? = nil
                ) {
                    self.accountHolderType = accountHolderType
                    self.accountNumber = accountNumber
                    self.accountType = accountType
                    self.financialConnectionsAccount = financialConnectionsAccount
                    self.routingNumber = routingNumber
                }

                public enum AccountHolderType: String, Codable, Hashable, Sendable {
                    case company
                    case individual
                }

                public enum AccountType: String, Codable, Hashable, Sendable {
                    case checking
                    case savings
                }
            }

            /// If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
            public struct WechatPay: Codable, Hashable, Sendable {
                public init() {}
            }

            /// If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
            public struct Zip: Codable, Hashable, Sendable {
                public init() {}
            }
        }

        /// Payment-method-specific configuration for this PaymentIntent.
        public struct PaymentMethodOptions: Codable, Hashable, Sendable {
            /// If this is a `acss_debit` PaymentMethod, this sub-hash contains details about the ACSS Debit payment method options.
            public var acssDebit: Stripe.Clearable<AcssDebit>?
            /// If this is an `affirm` PaymentMethod, this sub-hash contains details about the Affirm payment method options.
            public var affirm: Stripe.Clearable<Affirm>?
            /// If this is a `afterpay_clearpay` PaymentMethod, this sub-hash contains details about the Afterpay Clearpay payment.
            public var afterpayClearpay: Stripe.Clearable<AfterpayClearpay>?
            /// If this is a `alipay` PaymentMethod, this sub-hash contains details about the Alipay payment method options.
            public var alipay: Stripe.Clearable<Alipay>?
            /// If this is a `alma` PaymentMethod, this sub-hash contains details about the Alma payment method options.
            public var alma: Stripe.Clearable<Alma>?
            /// If this is a `amazon_pay` PaymentMethod, this sub-hash contains details about the Amazon Pay payment method options.
            public var amazonPay: Stripe.Clearable<AmazonPay>?
            /// If this is a `au_becs_debit` PaymentMethod, this sub-hash contains details about the AU BECS Direct Debit payment.
            public var auBecsDebit: Stripe.Clearable<AuBecsDebit>?
            /// If this is a `bacs_debit` PaymentMethod, this sub-hash contains details about the BACS Debit payment method options.
            public var bacsDebit: Stripe.Clearable<BacsDebit>?
            /// If this is a `bancontact` PaymentMethod, this sub-hash contains details about the Bancontact payment method options.
            public var bancontact: Stripe.Clearable<Bancontact>?
            /// If this is a `billie` PaymentMethod, this sub-hash contains details about the Billie payment method options.
            public var billie: Stripe.Clearable<Billie>?
            /// If this is a `bizum` PaymentMethod, this sub-hash contains details about the Bizum payment method options.
            public var bizum: Stripe.Clearable<Bizum>?
            /// If this is a `blik` PaymentMethod, this sub-hash contains details about the BLIK payment method options.
            public var blik: Stripe.Clearable<Blik>?
            /// If this is a `boleto` PaymentMethod, this sub-hash contains details about the Boleto payment method options.
            public var boleto: Stripe.Clearable<Boleto>?
            /// Configuration for any card payments attempted on this PaymentIntent.
            public var card: Stripe.Clearable<Card>?
            /// If this is a `card_present` PaymentMethod, this sub-hash contains details about the Card Present payment method.
            public var cardPresent: Stripe.Clearable<CardPresent>?
            /// If this is a `cashapp` PaymentMethod, this sub-hash contains details about the Cash App Pay payment method options.
            public var cashapp: Stripe.Clearable<Cashapp>?
            /// If this is a `crypto` PaymentMethod, this sub-hash contains details about the Crypto payment method options.
            public var crypto: Stripe.Clearable<Crypto>?
            /// If this is a `customer balance` PaymentMethod, this sub-hash contains details about the customer balance payment.
            public var customerBalance: Stripe.Clearable<CustomerBalance>?
            /// If this is a `eps` PaymentMethod, this sub-hash contains details about the EPS payment method options.
            public var eps: Stripe.Clearable<Eps>?
            /// If this is a `fpx` PaymentMethod, this sub-hash contains details about the FPX payment method options.
            public var fpx: Stripe.Clearable<Fpx>?
            /// If this is a `giropay` PaymentMethod, this sub-hash contains details about the Giropay payment method options.
            public var giropay: Stripe.Clearable<Giropay>?
            /// If this is a `grabpay` PaymentMethod, this sub-hash contains details about the Grabpay payment method options.
            public var grabpay: Stripe.Clearable<Grabpay>?
            /// If this is a `ideal` PaymentMethod, this sub-hash contains details about the Ideal payment method options.
            public var ideal: Stripe.Clearable<Ideal>?
            /// If this is a `interac_present` PaymentMethod, this sub-hash contains details about the Card Present payment method.
            public var interacPresent: Stripe.Clearable<InteracPresent>?
            /// If this is a `kakao_pay` PaymentMethod, this sub-hash contains details about the Kakao Pay payment method options.
            public var kakaoPay: Stripe.Clearable<KakaoPay>?
            /// If this is a `klarna` PaymentMethod, this sub-hash contains details about the Klarna payment method options.
            public var klarna: Stripe.Clearable<Klarna>?
            /// If this is a `konbini` PaymentMethod, this sub-hash contains details about the Konbini payment method options.
            public var konbini: Stripe.Clearable<Konbini>?
            /// If this is a `kr_card` PaymentMethod, this sub-hash contains details about the KR Card payment method options.
            public var krCard: Stripe.Clearable<KrCard>?
            /// If this is a `link` PaymentMethod, this sub-hash contains details about the Link payment method options (Link is also.
            public var link: Stripe.Clearable<Link>?
            /// If this is a `mb_way` PaymentMethod, this sub-hash contains details about the MB WAY payment method options.
            public var mbWay: Stripe.Clearable<MbWay>?
            /// If this is a `MobilePay` PaymentMethod, this sub-hash contains details about the MobilePay payment method options.
            public var mobilepay: Stripe.Clearable<Mobilepay>?
            /// If this is a `multibanco` PaymentMethod, this sub-hash contains details about the Multibanco payment method options.
            public var multibanco: Stripe.Clearable<Multibanco>?
            /// If this is a `naver_pay` PaymentMethod, this sub-hash contains details about the Naver Pay payment method options.
            public var naverPay: Stripe.Clearable<NaverPay>?
            /// If this is a `nz_bank_account` PaymentMethod, this sub-hash contains details about the NZ BECS Direct Debit payment.
            public var nzBankAccount: Stripe.Clearable<NzBankAccount>?
            /// If this is a `oxxo` PaymentMethod, this sub-hash contains details about the OXXO payment method options.
            public var oxxo: Stripe.Clearable<Oxxo>?
            /// If this is a `p24` PaymentMethod, this sub-hash contains details about the Przelewy24 payment method options.
            public var p24: Stripe.Clearable<P24>?
            /// If this is a `pay_by_bank` PaymentMethod, this sub-hash contains details about the PayByBank payment method options.
            public var payByBank: Stripe.Clearable<PayByBank>?
            /// If this is a `payco` PaymentMethod, this sub-hash contains details about the PAYCO payment method options.
            public var payco: Stripe.Clearable<Payco>?
            /// If this is a `paynow` PaymentMethod, this sub-hash contains details about the PayNow payment method options.
            public var paynow: Stripe.Clearable<Paynow>?
            /// If this is a `paypal` PaymentMethod, this sub-hash contains details about the PayPal payment method options.
            public var paypal: Stripe.Clearable<Paypal>?
            /// If this is a `paypay` PaymentMethod, this sub-hash contains details about the PayPay payment method options.
            public var paypay: Stripe.Clearable<Paypay>?
            /// If this is a `payto` PaymentMethod, this sub-hash contains details about the PayTo payment method options.
            public var payto: Stripe.Clearable<Payto>?
            /// If this is a `pix` PaymentMethod, this sub-hash contains details about the Pix payment method options.
            public var pix: Stripe.Clearable<Pix>?
            /// If this is a `promptpay` PaymentMethod, this sub-hash contains details about the PromptPay payment method options.
            public var promptpay: Stripe.Clearable<Promptpay>?
            /// If this is a `revolut_pay` PaymentMethod, this sub-hash contains details about the Revolut Pay payment method options.
            public var revolutPay: Stripe.Clearable<RevolutPay>?
            /// If this is a `samsung_pay` PaymentMethod, this sub-hash contains details about the Samsung Pay payment method options.
            public var samsungPay: Stripe.Clearable<SamsungPay>?
            /// If this is a `satispay` PaymentMethod, this sub-hash contains details about the Satispay payment method options.
            public var satispay: Stripe.Clearable<Satispay>?
            /// If this is a `scalapay` PaymentMethod, this sub-hash contains details about the ScalaPay payment method options.
            public var scalapay: Stripe.Clearable<Scalapay>?
            /// If this is a `sepa_debit` PaymentIntent, this sub-hash contains details about the SEPA Debit payment method options.
            public var sepaDebit: Stripe.Clearable<SepaDebit>?
            /// If this is a `sequra` PaymentMethod, this sub-hash contains details about the SeQura payment method options.
            public var sequra: Stripe.Clearable<Sequra>?
            /// If this is a `sofort` PaymentMethod, this sub-hash contains details about the SOFORT payment method options.
            public var sofort: Stripe.Clearable<Sofort>?
            /// If this is a `sunbit` PaymentMethod, this sub-hash contains details about the Sunbit payment method options.
            public var sunbit: Stripe.Clearable<Sunbit>?
            /// If this is a `Swish` PaymentMethod, this sub-hash contains details about the Swish payment method options.
            public var swish: Stripe.Clearable<Swish>?
            /// If this is a `twint` PaymentMethod, this sub-hash contains details about the TWINT payment method options.
            public var twint: Stripe.Clearable<Twint>?
            /// If this is a `upi` PaymentIntent, this sub-hash contains details about the UPI payment method options.
            public var upi: Stripe.Clearable<Upi>?
            /// If this is a `us_bank_account` PaymentMethod, this sub-hash contains details about the US bank account payment method.
            public var usBankAccount: Stripe.Clearable<UsBankAccount>?
            /// If this is a `wechat_pay` PaymentMethod, this sub-hash contains details about the WeChat Pay payment method options.
            public var wechatPay: Stripe.Clearable<WechatPay>?
            /// If this is a `zip` PaymentMethod, this sub-hash contains details about the Zip payment method options.
            public var zip: Stripe.Clearable<Zip>?

            public init(
                acssDebit: Stripe.Clearable<AcssDebit>? = nil,
                affirm: Stripe.Clearable<Affirm>? = nil,
                afterpayClearpay: Stripe.Clearable<AfterpayClearpay>? = nil,
                alipay: Stripe.Clearable<Alipay>? = nil,
                alma: Stripe.Clearable<Alma>? = nil,
                amazonPay: Stripe.Clearable<AmazonPay>? = nil,
                auBecsDebit: Stripe.Clearable<AuBecsDebit>? = nil,
                bacsDebit: Stripe.Clearable<BacsDebit>? = nil,
                bancontact: Stripe.Clearable<Bancontact>? = nil,
                billie: Stripe.Clearable<Billie>? = nil,
                bizum: Stripe.Clearable<Bizum>? = nil,
                blik: Stripe.Clearable<Blik>? = nil,
                boleto: Stripe.Clearable<Boleto>? = nil,
                card: Stripe.Clearable<Card>? = nil,
                cardPresent: Stripe.Clearable<CardPresent>? = nil,
                cashapp: Stripe.Clearable<Cashapp>? = nil,
                crypto: Stripe.Clearable<Crypto>? = nil,
                customerBalance: Stripe.Clearable<CustomerBalance>? = nil,
                eps: Stripe.Clearable<Eps>? = nil,
                fpx: Stripe.Clearable<Fpx>? = nil,
                giropay: Stripe.Clearable<Giropay>? = nil,
                grabpay: Stripe.Clearable<Grabpay>? = nil,
                ideal: Stripe.Clearable<Ideal>? = nil,
                interacPresent: Stripe.Clearable<InteracPresent>? = nil,
                kakaoPay: Stripe.Clearable<KakaoPay>? = nil,
                klarna: Stripe.Clearable<Klarna>? = nil,
                konbini: Stripe.Clearable<Konbini>? = nil,
                krCard: Stripe.Clearable<KrCard>? = nil,
                link: Stripe.Clearable<Link>? = nil,
                mbWay: Stripe.Clearable<MbWay>? = nil,
                mobilepay: Stripe.Clearable<Mobilepay>? = nil,
                multibanco: Stripe.Clearable<Multibanco>? = nil,
                naverPay: Stripe.Clearable<NaverPay>? = nil,
                nzBankAccount: Stripe.Clearable<NzBankAccount>? = nil,
                oxxo: Stripe.Clearable<Oxxo>? = nil,
                p24: Stripe.Clearable<P24>? = nil,
                payByBank: Stripe.Clearable<PayByBank>? = nil,
                payco: Stripe.Clearable<Payco>? = nil,
                paynow: Stripe.Clearable<Paynow>? = nil,
                paypal: Stripe.Clearable<Paypal>? = nil,
                paypay: Stripe.Clearable<Paypay>? = nil,
                payto: Stripe.Clearable<Payto>? = nil,
                pix: Stripe.Clearable<Pix>? = nil,
                promptpay: Stripe.Clearable<Promptpay>? = nil,
                revolutPay: Stripe.Clearable<RevolutPay>? = nil,
                samsungPay: Stripe.Clearable<SamsungPay>? = nil,
                satispay: Stripe.Clearable<Satispay>? = nil,
                scalapay: Stripe.Clearable<Scalapay>? = nil,
                sepaDebit: Stripe.Clearable<SepaDebit>? = nil,
                sequra: Stripe.Clearable<Sequra>? = nil,
                sofort: Stripe.Clearable<Sofort>? = nil,
                sunbit: Stripe.Clearable<Sunbit>? = nil,
                swish: Stripe.Clearable<Swish>? = nil,
                twint: Stripe.Clearable<Twint>? = nil,
                upi: Stripe.Clearable<Upi>? = nil,
                usBankAccount: Stripe.Clearable<UsBankAccount>? = nil,
                wechatPay: Stripe.Clearable<WechatPay>? = nil,
                zip: Stripe.Clearable<Zip>? = nil
            ) {
                self.acssDebit = acssDebit
                self.affirm = affirm
                self.afterpayClearpay = afterpayClearpay
                self.alipay = alipay
                self.alma = alma
                self.amazonPay = amazonPay
                self.auBecsDebit = auBecsDebit
                self.bacsDebit = bacsDebit
                self.bancontact = bancontact
                self.billie = billie
                self.bizum = bizum
                self.blik = blik
                self.boleto = boleto
                self.card = card
                self.cardPresent = cardPresent
                self.cashapp = cashapp
                self.crypto = crypto
                self.customerBalance = customerBalance
                self.eps = eps
                self.fpx = fpx
                self.giropay = giropay
                self.grabpay = grabpay
                self.ideal = ideal
                self.interacPresent = interacPresent
                self.kakaoPay = kakaoPay
                self.klarna = klarna
                self.konbini = konbini
                self.krCard = krCard
                self.link = link
                self.mbWay = mbWay
                self.mobilepay = mobilepay
                self.multibanco = multibanco
                self.naverPay = naverPay
                self.nzBankAccount = nzBankAccount
                self.oxxo = oxxo
                self.p24 = p24
                self.payByBank = payByBank
                self.payco = payco
                self.paynow = paynow
                self.paypal = paypal
                self.paypay = paypay
                self.payto = payto
                self.pix = pix
                self.promptpay = promptpay
                self.revolutPay = revolutPay
                self.samsungPay = samsungPay
                self.satispay = satispay
                self.scalapay = scalapay
                self.sepaDebit = sepaDebit
                self.sequra = sequra
                self.sofort = sofort
                self.sunbit = sunbit
                self.swish = swish
                self.twint = twint
                self.upi = upi
                self.usBankAccount = usBankAccount
                self.wechatPay = wechatPay
                self.zip = zip
            }

            public struct AcssDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                    self.verificationMethod = verificationMethod
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                    case microdeposits
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// A URL for custom mandate text to render during confirmation step.
                    public var customMandateUrl: String?
                    /// Description of the mandate interval.
                    public var intervalDescription: String?
                    /// Payment schedule for the mandate.
                    public var paymentSchedule: PaymentSchedule?
                    /// Transaction type of the mandate.
                    public var transactionType: TransactionType?

                    public init(
                        customMandateUrl: String? = nil,
                        intervalDescription: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        transactionType: TransactionType? = nil
                    ) {
                        self.customMandateUrl = customMandateUrl
                        self.intervalDescription = intervalDescription
                        self.paymentSchedule = paymentSchedule
                        self.transactionType = transactionType
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case combined
                        case interval
                        case sporadic
                    }

                    public enum TransactionType: String, Codable, Hashable, Sendable {
                        case business
                        case personal
                    }
                }
            }

            public struct Affirm: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Preferred language of the Affirm authorization page that the customer is redirected to.
                public var preferredLocale: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    preferredLocale: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.preferredLocale = preferredLocale
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct AfterpayClearpay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// An internal identifier or reference that this payment corresponds to.
                public var reference: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    reference: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.reference = reference
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Alipay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Alma: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?

                public init(
                    captureMethod: CaptureMethod? = nil
                ) {
                    self.captureMethod = captureMethod
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct AmazonPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct AuBecsDebit: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct BacsDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Prefix used to generate the Mandate reference.
                    public var referencePrefix: String?

                    public init(
                        referencePrefix: String? = nil
                    ) {
                        self.referencePrefix = referencePrefix
                    }
                }
            }

            public struct Bancontact: Codable, Hashable, Sendable {
                /// Preferred language of the Bancontact authorization page that the customer is redirected to.
                public var preferredLanguage: PreferredLanguage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    preferredLanguage: PreferredLanguage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.preferredLanguage = preferredLanguage
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum PreferredLanguage: String, Codable, Hashable, Sendable {
                    case de
                    case en
                    case fr
                    case nl
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Billie: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Registration details about the buyer's organization.
                public var companyDetails: Stripe.Clearable<CompanyDetails>?
                /// An identifier or reference that this payment corresponds to.
                public var reference: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    companyDetails: Stripe.Clearable<CompanyDetails>? = nil,
                    reference: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.companyDetails = companyDetails
                    self.reference = reference
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public struct CompanyDetails: Codable, Hashable, Sendable {
                    /// The address the company or entity is registered with.
                    public var registeredAddress: Stripe.Clearable<RegisteredAddress>?
                    /// Company or entity name.
                    public var registeredName: String?
                    /// The official registration number for the given registration type.
                    public var registrationNumber: String?
                    /// Type of registration the company or entity holds in their registered country.
                    public var registrationType: RegistrationType?
                    /// VAT id number.
                    public var vat: String?

                    public init(
                        registeredAddress: Stripe.Clearable<RegisteredAddress>? = nil,
                        registeredName: String? = nil,
                        registrationNumber: String? = nil,
                        registrationType: RegistrationType? = nil,
                        vat: String? = nil
                    ) {
                        self.registeredAddress = registeredAddress
                        self.registeredName = registeredName
                        self.registrationNumber = registrationNumber
                        self.registrationType = registrationType
                        self.vat = vat
                    }

                    public enum RegistrationType: String, Codable, Hashable, Sendable {
                        case value = ""
                        case chEin = "ch_ein"
                        case deHrb = "de_hrb"
                        case dkCvr = "dk_cvr"
                        case esCif = "es_cif"
                        case fiTunnus = "fi_tunnus"
                        case frSiren = "fr_siren"
                        case frSiret = "fr_siret"
                        case itRea = "it_rea"
                        case nlKvk = "nl_kvk"
                        case noOrgNumber = "no_org_number"
                        case noPno = "no_pno"
                        case seOrgNumber = "se_org_number"
                        case sePno = "se_pno"
                        case ukCrn = "uk_crn"
                    }

                    public struct RegisteredAddress: Codable, Hashable, Sendable {
                        /// City, district, suburb, town, or village.
                        public var city: String?
                        /// Two-letter country code.
                        public var country: String?
                        /// Address line 1 (e.g., street, PO Box, or company name).
                        public var line1: String?
                        /// Address line 2 (e.g., apartment, suite, unit, or building).
                        public var line2: String?
                        /// ZIP or postal code.
                        public var postalCode: String?
                        /// State, county, province, or region.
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

            public struct Bizum: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Blik: Codable, Hashable, Sendable {
                /// The 6-digit BLIK code that a customer has generated using their banking application.
                public var code: String?
                /// Details of the BLIK mandate.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    code: String? = nil,
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.code = code
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }

                /// Details of the BLIK mandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Expiry date of the mandate.
                    public var expiresAt: Date?

                    public init(
                        expiresAt: Date? = nil
                    ) {
                        self.expiresAt = expiresAt
                    }
                }
            }

            public struct Boleto: Codable, Hashable, Sendable {
                /// The number of calendar days before a Boleto voucher expires.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Card: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// A single-use `cvc_update` Token that represents a card CVC value.
                public var cvcToken: String?
                /// Installment configuration for payments attempted on this PaymentIntent.
                public var installments: Installments?
                /// Configuration options for setting up an eMandate for cards issued in India.
                public var mandateOptions: MandateOptions?
                /// When specified, this parameter indicates that a transaction will be marked as MOTO (Mail Order Telephone Order) and.
                public var moto: Bool?
                /// Selected network to process this PaymentIntent on.
                public var network: Network?
                /// Request ability to capture beyond the standard authorization validity window for this PaymentIntent.
                public var requestExtendedAuthorization: RequestExtendedAuthorization?
                /// Request ability to increment the authorization for this PaymentIntent.
                public var requestIncrementalAuthorization: RequestIncrementalAuthorization?
                /// Request ability to make multiple captures for this PaymentIntent.
                public var requestMulticapture: RequestMulticapture?
                /// Request ability to overcapture for this PaymentIntent.
                public var requestOvercapture: RequestOvercapture?
                /// We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based.
                public var requestThreeDSecure: RequestThreeDSecure?
                /// When enabled, using a card that is attached to a customer will require the CVC to be provided again (i.e.
                public var requireCvcRecollection: Bool?
                /// Set to indicate the future transaction type usage for the card being set up.
                public var setupCredentialUsage: SetupCredentialUsage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Provides information about a card payment that customers see on their statements.
                public var statementDescriptorSuffixKana: String?
                /// Provides information about a card payment that customers see on their statements.
                public var statementDescriptorSuffixKanji: String?
                /// Use this parameter in scenarios where you collect card details and charge them later.
                public var storedCredentialUsage: StoredCredentialUsage?
                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public var threeDSecure: ThreeDSecure?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    cvcToken: String? = nil,
                    installments: Installments? = nil,
                    mandateOptions: MandateOptions? = nil,
                    moto: Bool? = nil,
                    network: Network? = nil,
                    requestExtendedAuthorization: RequestExtendedAuthorization? = nil,
                    requestIncrementalAuthorization: RequestIncrementalAuthorization? = nil,
                    requestMulticapture: RequestMulticapture? = nil,
                    requestOvercapture: RequestOvercapture? = nil,
                    requestThreeDSecure: RequestThreeDSecure? = nil,
                    requireCvcRecollection: Bool? = nil,
                    setupCredentialUsage: SetupCredentialUsage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    statementDescriptorSuffixKana: String? = nil,
                    statementDescriptorSuffixKanji: String? = nil,
                    storedCredentialUsage: StoredCredentialUsage? = nil,
                    threeDSecure: ThreeDSecure? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.cvcToken = cvcToken
                    self.installments = installments
                    self.mandateOptions = mandateOptions
                    self.moto = moto
                    self.network = network
                    self.requestExtendedAuthorization = requestExtendedAuthorization
                    self.requestIncrementalAuthorization = requestIncrementalAuthorization
                    self.requestMulticapture = requestMulticapture
                    self.requestOvercapture = requestOvercapture
                    self.requestThreeDSecure = requestThreeDSecure
                    self.requireCvcRecollection = requireCvcRecollection
                    self.setupCredentialUsage = setupCredentialUsage
                    self.setupFutureUsage = setupFutureUsage
                    self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
                    self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
                    self.storedCredentialUsage = storedCredentialUsage
                    self.threeDSecure = threeDSecure
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum Network: String, Codable, Hashable, Sendable {
                    case amex
                    case cartesBancaires = "cartes_bancaires"
                    case diners
                    case discover
                    case eftposAu = "eftpos_au"
                    case girocard
                    case interac
                    case jcb
                    case link
                    case mastercard
                    case unionpay
                    case unknown
                    case visa
                }

                public enum RequestExtendedAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestIncrementalAuthorization: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestMulticapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestOvercapture: String, Codable, Hashable, Sendable {
                    case ifAvailable = "if_available"
                    case never
                }

                public enum RequestThreeDSecure: String, Codable, Hashable, Sendable {
                    case `any`
                    case automatic
                    case challenge
                }

                public enum SetupCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum StoredCredentialUsage: String, Codable, Hashable, Sendable {
                    case installment
                    case recurring
                    case unscheduled
                }

                /// Installment configuration for payments attempted on this PaymentIntent.
                public struct Installments: Codable, Hashable, Sendable {
                    /// Setting to true enables installments for this PaymentIntent.
                    public var enabled: Bool?
                    /// The selected installment plan to use for this payment attempt.
                    public var plan: Stripe.Clearable<Plan>?

                    public init(
                        enabled: Bool? = nil,
                        plan: Stripe.Clearable<Plan>? = nil
                    ) {
                        self.enabled = enabled
                        self.plan = plan
                    }

                    public struct Plan: Codable, Hashable, Sendable {
                        /// For `fixed_count` installment plans, this is required.
                        public var count: Int?
                        /// For `fixed_count` installment plans, this is required.
                        public var interval: String?
                        /// Type of installment plan, one of `fixed_count`, `bonus`, or `revolving`.
                        public var `type`: Type

                        public init(
                            count: Int? = nil,
                            interval: String? = nil,
                            `type`: Type
                        ) {
                            self.count = count
                            self.interval = interval
                            self.`type` = `type`
                        }

                        public enum `Type`: String, Codable, Hashable, Sendable {
                            case bonus
                            case fixedCount = "fixed_count"
                            case revolving
                        }
                    }
                }

                /// Configuration options for setting up an eMandate for cards issued in India.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments, specified in the presentment currency.
                    public var amount: Int
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?
                    /// Specifies payment frequency.
                    public var interval: Interval
                    /// The number of intervals between payments.
                    public var intervalCount: Int?
                    /// Unique identifier for the mandate or subscription.
                    public var reference: String
                    /// Start date of the mandate or subscription.
                    public var startDate: Date
                    /// Specifies the type of mandates supported.
                    public var supportedTypes: [String]?

                    public init(
                        amount: Int,
                        amountType: AmountType,
                        description: String? = nil,
                        endDate: Date? = nil,
                        interval: Interval,
                        intervalCount: Int? = nil,
                        reference: String,
                        startDate: Date,
                        supportedTypes: [String]? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.reference = reference
                        self.startDate = startDate
                        self.supportedTypes = supportedTypes
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case sporadic
                        case week
                        case year
                    }
                }

                /// If 3D Secure authentication was performed with a third-party provider, the authentication details to use for this.
                public struct ThreeDSecure: Codable, Hashable, Sendable {
                    /// The `transStatus` returned from the card Issuer’s ACS in the ARes.
                    public var aresTransStatus: AresTransStatus?
                    /// The cryptogram, also known as the "authentication value" (AAV, CAVV or AEVV).
                    public var cryptogram: String
                    /// The Electronic Commerce Indicator (ECI) is returned by your 3D Secure provider and indicates what degree of.
                    public var electronicCommerceIndicator: ElectronicCommerceIndicator?
                    /// The exemption requested via 3DS and accepted by the issuer at authentication time.
                    public var exemptionIndicator: ExemptionIndicator?
                    /// Network specific 3DS fields.
                    public var networkOptions: NetworkOptions?
                    /// The challenge indicator (`threeDSRequestorChallengeInd`) which was requested in the AReq sent to the card Issuer's.
                    public var requestorChallengeIndicator: String?
                    /// For 3D Secure 1, the XID.
                    public var transactionId: String
                    /// The version of 3D Secure that was performed.
                    public var version: Version

                    public init(
                        aresTransStatus: AresTransStatus? = nil,
                        cryptogram: String,
                        electronicCommerceIndicator: ElectronicCommerceIndicator? = nil,
                        exemptionIndicator: ExemptionIndicator? = nil,
                        networkOptions: NetworkOptions? = nil,
                        requestorChallengeIndicator: String? = nil,
                        transactionId: String,
                        version: Version
                    ) {
                        self.aresTransStatus = aresTransStatus
                        self.cryptogram = cryptogram
                        self.electronicCommerceIndicator = electronicCommerceIndicator
                        self.exemptionIndicator = exemptionIndicator
                        self.networkOptions = networkOptions
                        self.requestorChallengeIndicator = requestorChallengeIndicator
                        self.transactionId = transactionId
                        self.version = version
                    }

                    public enum AresTransStatus: String, Codable, Hashable, Sendable {
                        case A
                        case C
                        case I
                        case N
                        case R
                        case U
                        case Y
                    }

                    public enum ElectronicCommerceIndicator: String, Codable, Hashable, Sendable {
                        case value01 = "01"
                        case value02 = "02"
                        case value05 = "05"
                        case value06 = "06"
                        case value07 = "07"
                    }

                    public enum ExemptionIndicator: String, Codable, Hashable, Sendable {
                        case lowRisk = "low_risk"
                        case none
                    }

                    public enum Version: String, Codable, Hashable, Sendable {
                        case value1_0_2 = "1.0.2"
                        case value2_1_0 = "2.1.0"
                        case value2_2_0 = "2.2.0"
                        case value2_3_0 = "2.3.0"
                        case value2_3_1 = "2.3.1"
                    }

                    /// Network specific 3DS fields.
                    public struct NetworkOptions: Codable, Hashable, Sendable {
                        /// Cartes Bancaires-specific 3DS fields.
                        public var cartesBancaires: CartesBancaires?

                        public init(
                            cartesBancaires: CartesBancaires? = nil
                        ) {
                            self.cartesBancaires = cartesBancaires
                        }

                        /// Cartes Bancaires-specific 3DS fields.
                        public struct CartesBancaires: Codable, Hashable, Sendable {
                            /// The cryptogram calculation algorithm used by the card Issuer's ACS to calculate the Authentication cryptogram.
                            public var cbAvalgo: CbAvalgo
                            /// The exemption indicator returned from Cartes Bancaires in the ARes.
                            public var cbExemption: String?
                            /// The risk score returned from Cartes Bancaires in the ARes.
                            public var cbScore: Int?

                            public init(
                                cbAvalgo: CbAvalgo,
                                cbExemption: String? = nil,
                                cbScore: Int? = nil
                            ) {
                                self.cbAvalgo = cbAvalgo
                                self.cbExemption = cbExemption
                                self.cbScore = cbScore
                            }

                            public enum CbAvalgo: String, Codable, Hashable, Sendable {
                                case value0 = "0"
                                case value1 = "1"
                                case value2 = "2"
                                case value3 = "3"
                                case value4 = "4"
                                case A
                            }
                        }
                    }
                }
            }

            public struct CardPresent: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Request ability to capture this payment beyond the standard authorization validity window.
                public var requestExtendedAuthorization: Bool?
                /// Request ability to increment this PaymentIntent if the combination of MCC and card brand is eligible.
                public var requestIncrementalAuthorizationSupport: Bool?
                /// Network routing priority on co-branded EMV cards supporting domestic debit and international card schemes.
                public var routing: Routing?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    requestExtendedAuthorization: Bool? = nil,
                    requestIncrementalAuthorizationSupport: Bool? = nil,
                    routing: Routing? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.requestExtendedAuthorization = requestExtendedAuthorization
                    self.requestIncrementalAuthorizationSupport = requestIncrementalAuthorizationSupport
                    self.routing = routing
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case manual
                    case manualPreferred = "manual_preferred"
                }

                /// Network routing priority on co-branded EMV cards supporting domestic debit and international card schemes.
                public struct Routing: Codable, Hashable, Sendable {
                    /// Routing requested priority.
                    public var requestedPriority: RequestedPriority?

                    public init(
                        requestedPriority: RequestedPriority? = nil
                    ) {
                        self.requestedPriority = requestedPriority
                    }

                    public enum RequestedPriority: String, Codable, Hashable, Sendable {
                        case domestic
                        case international
                    }
                }
            }

            public struct Cashapp: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Crypto: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct CustomerBalance: Codable, Hashable, Sendable {
                /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                public var bankTransfer: BankTransfer?
                /// The funding method type to be used when there are not enough funds in the customer balance.
                public var fundingType: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    bankTransfer: BankTransfer? = nil,
                    fundingType: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.bankTransfer = bankTransfer
                    self.fundingType = fundingType
                    self.setupFutureUsage = setupFutureUsage
                }

                /// Configuration for the bank transfer funding type, if the `funding_type` is set to `bank_transfer`.
                public struct BankTransfer: Codable, Hashable, Sendable {
                    /// Configuration for the eu_bank_transfer funding type.
                    public var euBankTransfer: EuBankTransfer?
                    /// List of address types that should be returned in the financial_addresses response.
                    public var requestedAddressTypes: [RequestedAddressTypes]?
                    /// The list of bank transfer types that this PaymentIntent is allowed to use for funding Permitted values include.
                    public var `type`: Type

                    public init(
                        euBankTransfer: EuBankTransfer? = nil,
                        requestedAddressTypes: [RequestedAddressTypes]? = nil,
                        `type`: Type
                    ) {
                        self.euBankTransfer = euBankTransfer
                        self.requestedAddressTypes = requestedAddressTypes
                        self.`type` = `type`
                    }

                    public enum RequestedAddressTypes: String, Codable, Hashable, Sendable {
                        case aba
                        case iban
                        case sepa
                        case sortCode = "sort_code"
                        case spei
                        case swift
                        case zengin
                    }

                    public enum `Type`: String, Codable, Hashable, Sendable {
                        case euBankTransfer = "eu_bank_transfer"
                        case gbBankTransfer = "gb_bank_transfer"
                        case jpBankTransfer = "jp_bank_transfer"
                        case mxBankTransfer = "mx_bank_transfer"
                        case usBankTransfer = "us_bank_transfer"
                    }

                    /// Configuration for the eu_bank_transfer funding type.
                    public struct EuBankTransfer: Codable, Hashable, Sendable {
                        /// The desired country code of the bank account information.
                        public var country: String

                        public init(
                            country: String
                        ) {
                            self.country = country
                        }
                    }
                }
            }

            public struct Eps: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Fpx: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Giropay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Grabpay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Ideal: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct InteracPresent: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct KakaoPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Klarna: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// On-demand details if setting up or charging an on-demand payment.
                public var onDemand: OnDemand?
                /// Preferred language of the Klarna authorization page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Subscription details if setting up or charging a subscription.
                public var subscriptions: Stripe.Clearable<[Subscriptions]>?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    onDemand: OnDemand? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    subscriptions: Stripe.Clearable<[Subscriptions]>? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.onDemand = onDemand
                    self.preferredLocale = preferredLocale
                    self.setupFutureUsage = setupFutureUsage
                    self.subscriptions = subscriptions
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deCH = "de-CH"
                    case deDE = "de-DE"
                    case elGR = "el-GR"
                    case enAT = "en-AT"
                    case enAU = "en-AU"
                    case enBE = "en-BE"
                    case enCA = "en-CA"
                    case enCH = "en-CH"
                    case enCZ = "en-CZ"
                    case enDE = "en-DE"
                    case enDK = "en-DK"
                    case enES = "en-ES"
                    case enFI = "en-FI"
                    case enFR = "en-FR"
                    case enGB = "en-GB"
                    case enGR = "en-GR"
                    case enIE = "en-IE"
                    case enIT = "en-IT"
                    case enNL = "en-NL"
                    case enNO = "en-NO"
                    case enNZ = "en-NZ"
                    case enPL = "en-PL"
                    case enPT = "en-PT"
                    case enRO = "en-RO"
                    case enSE = "en-SE"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case esUS = "es-US"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frCA = "fr-CA"
                    case frCH = "fr-CH"
                    case frFR = "fr-FR"
                    case itCH = "it-CH"
                    case itIT = "it-IT"
                    case nbNO = "nb-NO"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case roRO = "ro-RO"
                    case svFI = "sv-FI"
                    case svSE = "sv-SE"
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// On-demand details if setting up or charging an on-demand payment.
                public struct OnDemand: Codable, Hashable, Sendable {
                    /// Your average amount value.
                    public var averageAmount: Int?
                    /// The maximum value you may charge a customer per purchase.
                    public var maximumAmount: Int?
                    /// The lowest or minimum value you may charge a customer per purchase.
                    public var minimumAmount: Int?
                    /// Interval at which the customer is making purchases.
                    public var purchaseInterval: PurchaseInterval?
                    /// The number of `purchase_interval` between charges.
                    public var purchaseIntervalCount: Int?

                    public init(
                        averageAmount: Int? = nil,
                        maximumAmount: Int? = nil,
                        minimumAmount: Int? = nil,
                        purchaseInterval: PurchaseInterval? = nil,
                        purchaseIntervalCount: Int? = nil
                    ) {
                        self.averageAmount = averageAmount
                        self.maximumAmount = maximumAmount
                        self.minimumAmount = minimumAmount
                        self.purchaseInterval = purchaseInterval
                        self.purchaseIntervalCount = purchaseIntervalCount
                    }

                    public enum PurchaseInterval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }
                }

                public struct Subscriptions: Codable, Hashable, Sendable {
                    /// Unit of time between subscription charges.
                    public var interval: Interval
                    /// The number of intervals (specified in the `interval` attribute) between subscription charges.
                    public var intervalCount: Int?
                    /// Name for subscription.
                    public var name: String?
                    /// Describes the upcoming charge for this subscription.
                    public var nextBilling: NextBilling?
                    /// A non-customer-facing reference to correlate subscription charges in the Klarna app.
                    public var reference: String

                    public init(
                        interval: Interval,
                        intervalCount: Int? = nil,
                        name: String? = nil,
                        nextBilling: NextBilling? = nil,
                        reference: String
                    ) {
                        self.interval = interval
                        self.intervalCount = intervalCount
                        self.name = name
                        self.nextBilling = nextBilling
                        self.reference = reference
                    }

                    public enum Interval: String, Codable, Hashable, Sendable {
                        case day
                        case month
                        case week
                        case year
                    }

                    /// Describes the upcoming charge for this subscription.
                    public struct NextBilling: Codable, Hashable, Sendable {
                        /// The amount of the next charge for the subscription.
                        public var amount: Int
                        /// The date of the next charge for the subscription in YYYY-MM-DD format.
                        public var date: String

                        public init(
                            amount: Int,
                            date: String
                        ) {
                            self.amount = amount
                            self.date = date
                        }
                    }
                }
            }

            public struct Konbini: Codable, Hashable, Sendable {
                /// An optional 10 to 11 digit numeric-only string determining the confirmation code at applicable convenience stores.
                public var confirmationNumber: String?
                /// The number of calendar days (between 1 and 60) after which Konbini payment instructions will expire.
                public var expiresAfterDays: Stripe.Clearable<Int>?
                /// The timestamp at which the Konbini payment instructions will expire.
                public var expiresAt: Stripe.Clearable<Date>?
                /// A product descriptor of up to 22 characters, which will appear to customers at the convenience store.
                public var productDescription: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    confirmationNumber: String? = nil,
                    expiresAfterDays: Stripe.Clearable<Int>? = nil,
                    expiresAt: Stripe.Clearable<Date>? = nil,
                    productDescription: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.confirmationNumber = confirmationNumber
                    self.expiresAfterDays = expiresAfterDays
                    self.expiresAt = expiresAt
                    self.productDescription = productDescription
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct KrCard: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Link: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// [Deprecated] This is a legacy parameter that no longer has any function.
                public var persistentToken: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    persistentToken: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.persistentToken = persistentToken
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct MbWay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Mobilepay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Multibanco: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct NaverPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct NzBankAccount: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Oxxo: Codable, Hashable, Sendable {
                /// The number of calendar days before an OXXO voucher expires.
                public var expiresAfterDays: Int?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    expiresAfterDays: Int? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.expiresAfterDays = expiresAfterDays
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct P24: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?
                /// Confirm that the payer has accepted the P24 terms and conditions.
                public var tosShownAndAccepted: Bool?

                public init(
                    setupFutureUsage: String? = nil,
                    tosShownAndAccepted: Bool? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                    self.tosShownAndAccepted = tosShownAndAccepted
                }
            }

            public struct PayByBank: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Payco: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Paynow: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Paypal: Codable, Hashable, Sendable {
                /// Controls when the funds will be captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Preferred locale of the PayPal checkout page that the customer is redirected to.
                public var preferredLocale: PreferredLocale?
                /// A reference of the PayPal transaction visible to customer which is mapped to PayPal's invoice ID.
                public var reference: String?
                /// The risk correlation ID for an on-session payment using a saved PayPal payment method.
                public var riskCorrelationId: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    preferredLocale: PreferredLocale? = nil,
                    reference: String? = nil,
                    riskCorrelationId: String? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.preferredLocale = preferredLocale
                    self.reference = reference
                    self.riskCorrelationId = riskCorrelationId
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum PreferredLocale: String, Codable, Hashable, Sendable {
                    case csCZ = "cs-CZ"
                    case daDK = "da-DK"
                    case deAT = "de-AT"
                    case deDE = "de-DE"
                    case deLU = "de-LU"
                    case elGR = "el-GR"
                    case enGB = "en-GB"
                    case enUS = "en-US"
                    case esES = "es-ES"
                    case fiFI = "fi-FI"
                    case frBE = "fr-BE"
                    case frFR = "fr-FR"
                    case frLU = "fr-LU"
                    case huHU = "hu-HU"
                    case itIT = "it-IT"
                    case nlBE = "nl-BE"
                    case nlNL = "nl-NL"
                    case plPL = "pl-PL"
                    case ptPT = "pt-PT"
                    case skSK = "sk-SK"
                    case svSE = "sv-SE"
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Paypay: Codable, Hashable, Sendable {
                public init() {}
            }

            public struct Payto: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount that will be collected.
                    public var amount: Stripe.Clearable<Int>?
                    /// The type of amount that will be collected.
                    public var amountType: AmountType?
                    /// Date, in YYYY-MM-DD format, after which payments will not be collected.
                    public var endDate: String?
                    /// The periodicity at which payments will be collected.
                    public var paymentSchedule: PaymentSchedule?
                    /// The number of payments that will be made during a payment period.
                    public var paymentsPerPeriod: Stripe.Clearable<Int>?
                    /// The purpose for which payments are made.
                    public var purpose: Purpose?

                    public init(
                        amount: Stripe.Clearable<Int>? = nil,
                        amountType: AmountType? = nil,
                        endDate: String? = nil,
                        paymentSchedule: PaymentSchedule? = nil,
                        paymentsPerPeriod: Stripe.Clearable<Int>? = nil,
                        purpose: Purpose? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.endDate = endDate
                        self.paymentSchedule = paymentSchedule
                        self.paymentsPerPeriod = paymentsPerPeriod
                        self.purpose = purpose
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case value = ""
                        case fixed
                        case maximum
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case value = ""
                        case adhoc
                        case annual
                        case daily
                        case fortnightly
                        case monthly
                        case quarterly
                        case semiAnnual = "semi_annual"
                        case weekly
                    }

                    public enum Purpose: String, Codable, Hashable, Sendable {
                        case value = ""
                        case dependantSupport = "dependant_support"
                        case government
                        case loan
                        case mortgage
                        case other
                        case pension
                        case personal
                        case retail
                        case salary
                        case tax
                        case utility
                    }
                }
            }

            public struct Pix: Codable, Hashable, Sendable {
                /// Determines if the amount includes the IOF tax.
                public var amountIncludesIof: AmountIncludesIof?
                /// The number of seconds after PaymentIntent confirmation when the Pix expires (between 60 and 1209600, inclusive).
                public var expiresAfterSeconds: Int?
                /// The absolute Unix timestamp at which the Pix expires, between 60 and 1209600 seconds from the current time.
                public var expiresAt: Date?
                /// Additional fields for mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    amountIncludesIof: AmountIncludesIof? = nil,
                    expiresAfterSeconds: Int? = nil,
                    expiresAt: Date? = nil,
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.amountIncludesIof = amountIncludesIof
                    self.expiresAfterSeconds = expiresAfterSeconds
                    self.expiresAt = expiresAt
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                    case always
                    case never
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }

                /// Additional fields for mandate creation.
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

                    public enum AmountIncludesIof: String, Codable, Hashable, Sendable {
                        case always
                        case never
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }

                    public enum PaymentSchedule: String, Codable, Hashable, Sendable {
                        case halfyearly
                        case monthly
                        case quarterly
                        case weekly
                        case yearly
                    }
                }
            }

            public struct Promptpay: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct RevolutPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct SamsungPay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Satispay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }
            }

            public struct Scalapay: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?

                public init(
                    captureMethod: CaptureMethod? = nil
                ) {
                    self.captureMethod = captureMethod
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct SepaDebit: Codable, Hashable, Sendable {
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Prefix used to generate the Mandate reference.
                    public var referencePrefix: String?

                    public init(
                        referencePrefix: String? = nil
                    ) {
                        self.referencePrefix = referencePrefix
                    }
                }
            }

            public struct Sequra: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Sofort: Codable, Hashable, Sendable {
                /// Language shown to the payer on redirect.
                public var preferredLanguage: PreferredLanguage?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    preferredLanguage: PreferredLanguage? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.preferredLanguage = preferredLanguage
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum PreferredLanguage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case de
                    case en
                    case es
                    case fr
                    case it
                    case nl
                    case pl
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Sunbit: Codable, Hashable, Sendable {
                /// Controls when the funds are captured from the customer's account.
                public var captureMethod: CaptureMethod?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    captureMethod: CaptureMethod? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.captureMethod = captureMethod
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum CaptureMethod: String, Codable, Hashable, Sendable {
                    case value = ""
                    case manual
                }
            }

            public struct Swish: Codable, Hashable, Sendable {
                /// A reference for this payment to be displayed in the Swish app.
                public var reference: String?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    reference: String? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.reference = reference
                    self.setupFutureUsage = setupFutureUsage
                }
            }

            public struct Twint: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case none
                    case offSession = "off_session"
                }
            }

            public struct Upi: Codable, Hashable, Sendable {
                /// Configuration options for setting up an eMandate.
                public var mandateOptions: MandateOptions?
                public var setupFutureUsage: SetupFutureUsage?

                public init(
                    mandateOptions: MandateOptions? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil
                ) {
                    self.mandateOptions = mandateOptions
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                /// Configuration options for setting up an eMandate.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// Amount to be charged for future payments.
                    public var amount: Int?
                    /// One of `fixed` or `maximum`.
                    public var amountType: AmountType?
                    /// A description of the mandate or subscription that is meant to be displayed to the customer.
                    public var description: String?
                    /// End date of the mandate or subscription.
                    public var endDate: Date?

                    public init(
                        amount: Int? = nil,
                        amountType: AmountType? = nil,
                        description: String? = nil,
                        endDate: Date? = nil
                    ) {
                        self.amount = amount
                        self.amountType = amountType
                        self.description = description
                        self.endDate = endDate
                    }

                    public enum AmountType: String, Codable, Hashable, Sendable {
                        case fixed
                        case maximum
                    }
                }
            }

            public struct UsBankAccount: Codable, Hashable, Sendable {
                /// Additional fields for Financial Connections Session creation.
                public var financialConnections: FinancialConnections?
                /// Additional fields for Mandate creation.
                public var mandateOptions: MandateOptions?
                /// Additional fields for network related functions.
                public var networks: Networks?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: SetupFutureUsage?
                /// Controls when Stripe will attempt to debit the funds from the customer's account.
                public var targetDate: String?
                /// The purpose of the transaction.
                public var transactionPurpose: TransactionPurpose?
                /// Bank account verification method.
                public var verificationMethod: VerificationMethod?

                public init(
                    financialConnections: FinancialConnections? = nil,
                    mandateOptions: MandateOptions? = nil,
                    networks: Networks? = nil,
                    setupFutureUsage: SetupFutureUsage? = nil,
                    targetDate: String? = nil,
                    transactionPurpose: TransactionPurpose? = nil,
                    verificationMethod: VerificationMethod? = nil
                ) {
                    self.financialConnections = financialConnections
                    self.mandateOptions = mandateOptions
                    self.networks = networks
                    self.setupFutureUsage = setupFutureUsage
                    self.targetDate = targetDate
                    self.transactionPurpose = transactionPurpose
                    self.verificationMethod = verificationMethod
                }

                public enum SetupFutureUsage: String, Codable, Hashable, Sendable {
                    case value = ""
                    case none
                    case offSession = "off_session"
                    case onSession = "on_session"
                }

                public enum TransactionPurpose: String, Codable, Hashable, Sendable {
                    case value = ""
                    case goods
                    case other
                    case services
                    case unspecified
                }

                public enum VerificationMethod: String, Codable, Hashable, Sendable {
                    case automatic
                    case instant
                    case microdeposits
                }

                /// Additional fields for Financial Connections Session creation.
                public struct FinancialConnections: Codable, Hashable, Sendable {
                    /// Provide filters for the linked accounts that the customer can select for the payment method.
                    public var filters: Filters?
                    /// The list of permissions to request.
                    public var permissions: [Permissions]?
                    /// List of data features that you would like to retrieve upon account creation.
                    public var prefetch: [Prefetch]?
                    /// For webview integrations only.
                    public var returnUrl: String?

                    public init(
                        filters: Filters? = nil,
                        permissions: [Permissions]? = nil,
                        prefetch: [Prefetch]? = nil,
                        returnUrl: String? = nil
                    ) {
                        self.filters = filters
                        self.permissions = permissions
                        self.prefetch = prefetch
                        self.returnUrl = returnUrl
                    }

                    public enum Permissions: String, Codable, Hashable, Sendable {
                        case balances
                        case ownership
                        case paymentMethod = "payment_method"
                        case transactions
                    }

                    public enum Prefetch: String, Codable, Hashable, Sendable {
                        case balances
                        case ownership
                        case transactions
                    }

                    /// Provide filters for the linked accounts that the customer can select for the payment method.
                    public struct Filters: Codable, Hashable, Sendable {
                        /// The account subcategories to use to filter for selectable accounts.
                        public var accountSubcategories: [AccountSubcategories]?

                        public init(
                            accountSubcategories: [AccountSubcategories]? = nil
                        ) {
                            self.accountSubcategories = accountSubcategories
                        }

                        public enum AccountSubcategories: String, Codable, Hashable, Sendable {
                            case checking
                            case savings
                        }
                    }
                }

                /// Additional fields for Mandate creation.
                public struct MandateOptions: Codable, Hashable, Sendable {
                    /// The method used to collect offline mandate customer acceptance.
                    public var collectionMethod: CollectionMethod?

                    public init(
                        collectionMethod: CollectionMethod? = nil
                    ) {
                        self.collectionMethod = collectionMethod
                    }

                    public enum CollectionMethod: String, Codable, Hashable, Sendable {
                        case value = ""
                        case paper
                    }
                }

                /// Additional fields for network related functions.
                public struct Networks: Codable, Hashable, Sendable {
                    /// Triggers validations to run across the selected networks.
                    public var requested: [Requested]?

                    public init(
                        requested: [Requested]? = nil
                    ) {
                        self.requested = requested
                    }

                    public enum Requested: String, Codable, Hashable, Sendable {
                        case ach
                        case usDomesticWire = "us_domestic_wire"
                    }
                }
            }

            public struct WechatPay: Codable, Hashable, Sendable {
                /// The app ID registered with WeChat Pay.
                public var appId: String?
                /// The client type that the end customer will pay from.
                public var client: Client?
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    appId: String? = nil,
                    client: Client? = nil,
                    setupFutureUsage: String? = nil
                ) {
                    self.appId = appId
                    self.client = client
                    self.setupFutureUsage = setupFutureUsage
                }

                public enum Client: String, Codable, Hashable, Sendable {
                    case android
                    case ios
                    case web
                }
            }

            public struct Zip: Codable, Hashable, Sendable {
                /// Indicates that you intend to make future payments with this PaymentIntent's payment method.
                public var setupFutureUsage: String?

                public init(
                    setupFutureUsage: String? = nil
                ) {
                    self.setupFutureUsage = setupFutureUsage
                }
            }
        }

        public struct Shipping: Codable, Hashable, Sendable {
            /// Shipping address.
            public var address: Address
            /// The delivery service that shipped a physical product, such as Fedex, UPS, USPS, etc.
            public var carrier: String?
            /// Recipient name.
            public var name: String
            /// Recipient phone (including extension).
            public var phone: String?
            /// The tracking number for a physical product, obtained from the delivery service.
            public var trackingNumber: String?

            public init(
                address: Address,
                carrier: String? = nil,
                name: String,
                phone: String? = nil,
                trackingNumber: String? = nil
            ) {
                self.address = address
                self.carrier = carrier
                self.name = name
                self.phone = phone
                self.trackingNumber = trackingNumber
            }

            /// Shipping address.
            public struct Address: Codable, Hashable, Sendable {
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

        /// Use this parameter to automatically create a Transfer when the payment succeeds.
        public struct TransferData: Codable, Hashable, Sendable {
            /// The amount that will be transferred automatically when a charge succeeds.
            public var amount: Int?
            /// An arbitrary string attached to the transfer.
            public var description: String?
            /// Set of key-value pairs that you can attach to an object.
            public var metadata: Stripe.Clearable<[String: String]>?
            /// The data with which to populate the destination payment.
            public var paymentData: PaymentData?

            public init(
                amount: Int? = nil,
                description: String? = nil,
                metadata: Stripe.Clearable<[String: String]>? = nil,
                paymentData: PaymentData? = nil
            ) {
                self.amount = amount
                self.description = description
                self.metadata = metadata
                self.paymentData = paymentData
            }

            /// The data with which to populate the destination payment.
            public struct PaymentData: Codable, Hashable, Sendable {
                /// An arbitrary string attached to the destination payment.
                public var description: String?
                /// Set of key-value pairs that you can attach to an object.
                public var metadata: Stripe.Clearable<[String: String]>?

                public init(
                    description: String? = nil,
                    metadata: Stripe.Clearable<[String: String]>? = nil
                ) {
                    self.description = description
                    self.metadata = metadata
                }
            }
        }
    }

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}

// POST /v1/payment_intents/{intent}/verify_microdeposits
extension Stripe.PaymentIntents.PaymentIntent.VerifyMicrodeposits {
    public struct Request: Codable, Hashable, Sendable {
        /// Two positive integers, in *cents*, equal to the values of the microdeposits sent to the bank account.
        public var amounts: [Int]?
        /// A six-character code starting with SM present in the microdeposit sent to the bank account.
        public var descriptorCode: String?
        /// Specifies which fields in the response should be expanded.
        public var expand: [String]?

        public init(
            amounts: [Int]? = nil,
            descriptorCode: String? = nil,
            expand: [String]? = nil
        ) {
            self.amounts = amounts
            self.descriptorCode = descriptorCode
            self.expand = expand
        }
    }

    public typealias Response = Stripe.PaymentIntents.PaymentIntent
}
