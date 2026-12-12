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

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

/// A Configurations object represents how features should be configured for terminal readers.
public struct TerminalConfiguration: Codable, Hashable, Sendable, Identifiable {
    public typealias ID = String
    public let id: ID
    /// String representing the object's type.
    public let object: String
    public var bbposWisepad3: BbposWisepad3?
    public var bbposWiseposE: BbposWiseposE?
    public var cellular: Cellular?
    /// Whether this Configuration is the default for your account.
    public var isAccountDefault: Bool?
    /// If the object exists in live mode, the value is `true`.
    public var livemode: Bool?
    /// String indicating the name of the Configuration object, set by the user.
    public var name: String?
    public var offline: Offline?
    public var readerSecurity: ReaderSecurity?
    public var rebootWindow: RebootWindow?
    public var stripeS700: StripeS700?
    public var stripeS710: StripeS710?
    public var stripeT600: StripeT600?
    public var tipping: Tipping?
    public var verifoneM425: VerifoneM425?
    public var verifoneP400: VerifoneP400?
    public var verifoneP630: VerifoneP630?
    public var verifoneUx700: VerifoneUx700?
    public var verifoneV660p: VerifoneV660p?
    public var wifi: Wifi?

    public init(
        id: ID,
        object: String,
        bbposWisepad3: BbposWisepad3? = nil,
        bbposWiseposE: BbposWiseposE? = nil,
        cellular: Cellular? = nil,
        isAccountDefault: Bool? = nil,
        livemode: Bool? = nil,
        name: String? = nil,
        offline: Offline? = nil,
        readerSecurity: ReaderSecurity? = nil,
        rebootWindow: RebootWindow? = nil,
        stripeS700: StripeS700? = nil,
        stripeS710: StripeS710? = nil,
        stripeT600: StripeT600? = nil,
        tipping: Tipping? = nil,
        verifoneM425: VerifoneM425? = nil,
        verifoneP400: VerifoneP400? = nil,
        verifoneP630: VerifoneP630? = nil,
        verifoneUx700: VerifoneUx700? = nil,
        verifoneV660p: VerifoneV660p? = nil,
        wifi: Wifi? = nil
    ) {
        self.id = id
        self.object = object
        self.bbposWisepad3 = bbposWisepad3
        self.bbposWiseposE = bbposWiseposE
        self.cellular = cellular
        self.isAccountDefault = isAccountDefault
        self.livemode = livemode
        self.name = name
        self.offline = offline
        self.readerSecurity = readerSecurity
        self.rebootWindow = rebootWindow
        self.stripeS700 = stripeS700
        self.stripeS710 = stripeS710
        self.stripeT600 = stripeT600
        self.tipping = tipping
        self.verifoneM425 = verifoneM425
        self.verifoneP400 = verifoneP400
        self.verifoneP630 = verifoneP630
        self.verifoneUx700 = verifoneUx700
        self.verifoneV660p = verifoneV660p
        self.wifi = wifi
    }

    public struct BbposWisepad3: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct BbposWiseposE: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct Cellular: Codable, Hashable, Sendable {
        /// Whether a cellular-capable reader can connect to the internet over cellular.
        public var enabled: Bool?

        public init(
            enabled: Bool? = nil
        ) {
            self.enabled = enabled
        }
    }

    public struct Offline: Codable, Hashable, Sendable {
        /// Determines whether to allow transactions to be collected while reader is offline.
        public var enabled: Bool?

        public init(
            enabled: Bool? = nil
        ) {
            self.enabled = enabled
        }
    }

    public struct ReaderSecurity: Codable, Hashable, Sendable {
        /// Passcode used to access a reader's admin menu.
        public var adminMenuPasscode: String?

        public init(
            adminMenuPasscode: String? = nil
        ) {
            self.adminMenuPasscode = adminMenuPasscode
        }
    }

    public struct RebootWindow: Codable, Hashable, Sendable {
        /// Integer between 0 to 23 that represents the end hour of the reboot time window.
        public var endHour: Int?
        /// Integer between 0 to 23 that represents the start hour of the reboot time window.
        public var startHour: Int?

        public init(
            endHour: Int? = nil,
            startHour: Int? = nil
        ) {
            self.endHour = endHour
            self.startHour = startHour
        }
    }

    public struct StripeS700: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct StripeS710: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct StripeT600: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct Tipping: Codable, Hashable, Sendable {
        public var aed: Aed?
        public var aud: Aud?
        public var cad: Cad?
        public var chf: Chf?
        public var czk: Czk?
        public var dkk: Dkk?
        public var eur: Eur?
        public var gbp: Gbp?
        public var gip: Gip?
        public var hkd: Hkd?
        public var huf: Huf?
        public var jpy: Jpy?
        public var mxn: Mxn?
        public var myr: Myr?
        public var nok: Nok?
        public var nzd: Nzd?
        public var pln: Pln?
        public var ron: Ron?
        public var sek: Sek?
        public var sgd: Sgd?
        public var usd: Usd?

        public init(
            aed: Aed? = nil,
            aud: Aud? = nil,
            cad: Cad? = nil,
            chf: Chf? = nil,
            czk: Czk? = nil,
            dkk: Dkk? = nil,
            eur: Eur? = nil,
            gbp: Gbp? = nil,
            gip: Gip? = nil,
            hkd: Hkd? = nil,
            huf: Huf? = nil,
            jpy: Jpy? = nil,
            mxn: Mxn? = nil,
            myr: Myr? = nil,
            nok: Nok? = nil,
            nzd: Nzd? = nil,
            pln: Pln? = nil,
            ron: Ron? = nil,
            sek: Sek? = nil,
            sgd: Sgd? = nil,
            usd: Usd? = nil
        ) {
            self.aed = aed
            self.aud = aud
            self.cad = cad
            self.chf = chf
            self.czk = czk
            self.dkk = dkk
            self.eur = eur
            self.gbp = gbp
            self.gip = gip
            self.hkd = hkd
            self.huf = huf
            self.jpy = jpy
            self.mxn = mxn
            self.myr = myr
            self.nok = nok
            self.nzd = nzd
            self.pln = pln
            self.ron = ron
            self.sek = sek
            self.sgd = sgd
            self.usd = usd
        }

        public struct Aed: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Aud: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Cad: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Chf: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Czk: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Dkk: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Eur: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Gbp: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Gip: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Hkd: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Huf: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Jpy: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Mxn: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Myr: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Nok: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Nzd: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Pln: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Ron: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Sek: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Sgd: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }

        public struct Usd: Codable, Hashable, Sendable {
            /// Fixed amounts displayed when collecting a tip.
            public var fixedAmounts: [Int]?
            /// Percentages displayed when collecting a tip.
            public var percentages: [Int]?
            /// Below this amount, fixed amounts will be displayed; above it, percentages will be displayed.
            public var smartTipThreshold: Int?

            public init(
                fixedAmounts: [Int]? = nil,
                percentages: [Int]? = nil,
                smartTipThreshold: Int? = nil
            ) {
                self.fixedAmounts = fixedAmounts
                self.percentages = percentages
                self.smartTipThreshold = smartTipThreshold
            }
        }
    }

    public struct VerifoneM425: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct VerifoneP400: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct VerifoneP630: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct VerifoneUx700: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct VerifoneV660p: Codable, Hashable, Sendable {
        /// A File ID representing an image to display on the reader.
        @Expandable<Stripe.Ref.File> public var splashscreen: String?

        public init(
            splashscreen: String? = nil
        ) {
            self._splashscreen = Expandable(id: splashscreen)
        }
    }

    public struct Wifi: Codable, Hashable, Sendable {
        /// Security type of the WiFi network.
        public var `type`: Type?
        /// The payload `type` selects.
        public var details: Details

        fileprivate enum CodingKeys: String, CodingKey {
            case `type`
            case enterpriseEapPeap
            case enterpriseEapTls
            case personalPsk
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

        /// Security type of the WiFi network.
        public enum `Type`: String, Codable, Hashable, Sendable {
            case enterpriseEapPeap = "enterprise_eap_peap"
            case enterpriseEapTls = "enterprise_eap_tls"
            case personalPsk = "personal_psk"
        }

        public struct EnterpriseEapPeap: Codable, Hashable, Sendable {
            /// A File ID representing a PEM file containing the server certificate.
            public var caCertificateFile: String?
            /// Password for connecting to the WiFi network.
            public var password: String?
            /// Name of the WiFi network.
            public var ssid: String?
            /// Username for connecting to the WiFi network.
            public var username: String?

            public init(
                caCertificateFile: String? = nil,
                password: String? = nil,
                ssid: String? = nil,
                username: String? = nil
            ) {
                self.caCertificateFile = caCertificateFile
                self.password = password
                self.ssid = ssid
                self.username = username
            }
        }

        public struct EnterpriseEapTls: Codable, Hashable, Sendable {
            /// A File ID representing a PEM file containing the server certificate.
            public var caCertificateFile: String?
            /// A File ID representing a PEM file containing the client certificate.
            public var clientCertificateFile: String?
            /// A File ID representing a PEM file containing the client RSA private key.
            public var privateKeyFile: String?
            /// Password for the private key file.
            public var privateKeyFilePassword: String?
            /// Name of the WiFi network.
            public var ssid: String?

            public init(
                caCertificateFile: String? = nil,
                clientCertificateFile: String? = nil,
                privateKeyFile: String? = nil,
                privateKeyFilePassword: String? = nil,
                ssid: String? = nil
            ) {
                self.caCertificateFile = caCertificateFile
                self.clientCertificateFile = clientCertificateFile
                self.privateKeyFile = privateKeyFile
                self.privateKeyFilePassword = privateKeyFilePassword
                self.ssid = ssid
            }
        }

        public struct PersonalPsk: Codable, Hashable, Sendable {
            /// Password for connecting to the WiFi network.
            public var password: String?
            /// Name of the WiFi network.
            public var ssid: String?

            public init(
                password: String? = nil,
                ssid: String? = nil
            ) {
                self.password = password
                self.ssid = ssid
            }
        }

        /// The payload `type` selects; `unknown` carries a type this package does not model.
        public indirect enum Details: Hashable, Sendable {
            case enterpriseEapPeap(EnterpriseEapPeap)
            case enterpriseEapTls(EnterpriseEapTls)
            case personalPsk(PersonalPsk)
            case unknown(type: String)

            public var enterpriseEapPeap: EnterpriseEapPeap? {
                if case .enterpriseEapPeap(let value) = self { return value }
                return nil
            }
            public var enterpriseEapTls: EnterpriseEapTls? {
                if case .enterpriseEapTls(let value) = self { return value }
                return nil
            }
            public var personalPsk: PersonalPsk? {
                if case .personalPsk(let value) = self { return value }
                return nil
            }

            fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {
                switch type {
                case "enterprise_eap_peap":
                    if let value = try container.decodeIfPresent(EnterpriseEapPeap.self, forKey: .enterpriseEapPeap) {
                        self = .enterpriseEapPeap(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "enterprise_eap_tls":
                    if let value = try container.decodeIfPresent(EnterpriseEapTls.self, forKey: .enterpriseEapTls) {
                        self = .enterpriseEapTls(value)
                    } else {
                        self = .unknown(type: type)
                    }
                case "personal_psk":
                    if let value = try container.decodeIfPresent(PersonalPsk.self, forKey: .personalPsk) {
                        self = .personalPsk(value)
                    } else {
                        self = .unknown(type: type)
                    }
                default: self = .unknown(type: type)
                }
            }

            fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {
                switch self {
                case .enterpriseEapPeap(let value): try container.encode(value, forKey: .enterpriseEapPeap)
                case .enterpriseEapTls(let value): try container.encode(value, forKey: .enterpriseEapTls)
                case .personalPsk(let value): try container.encode(value, forKey: .personalPsk)
                default: break
                }
            }
        }
    }
}

extension Stripe.Ref.TerminalConfiguration: Stripe.ResourceReference {
    public typealias Model = StripeTerminal.TerminalConfiguration
}
