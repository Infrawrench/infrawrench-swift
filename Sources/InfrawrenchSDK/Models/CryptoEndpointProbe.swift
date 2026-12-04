/*
 * InfrawrenchSDK v1.139.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.139.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct CryptoEndpointProbe: Codable, Hashable, Sendable {
    public enum HybridSupported: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case yes
        case no
        case unconfirmed
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "yes": self = .yes
            case "no": self = .no
            case "unconfirmed": self = .unconfirmed
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .yes: return "yes"
            case .no: return "no"
            case .unconfirmed: return "unconfirmed"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [HybridSupported] = [
            .yes,
            .no,
            .unconfirmed,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public struct Certificate: Codable, Hashable, Sendable {
        public var algorithm: String
        public var keySize: Int?
        public var curve: String?

        public init(
            algorithm: String,
            keySize: Int? = nil,
            curve: String? = nil
        ) {
            self.algorithm = algorithm
            self.keySize = keySize
            self.curve = curve
        }
    }

    public struct Ssh: Codable, Hashable, Sendable {
        public var banner: String?
        public var kexAlgorithms: [String]
        public var hostKeyAlgorithms: [String]

        public init(
            banner: String? = nil,
            kexAlgorithms: [String],
            hostKeyAlgorithms: [String]
        ) {
            self.banner = banner
            self.kexAlgorithms = kexAlgorithms
            self.hostKeyAlgorithms = hostKeyAlgorithms
        }
    }

    public var checkedAt: String
    public var tlsVersion: String?
    /// The key exchange group an ordinary handshake negotiated, when it could be
    /// read.
    public var negotiatedGroup: String?
    /// Whether the server accepts a hybrid key exchange. `unconfirmed`: it
    /// answered with a classical group in a way that does not rule a hybrid out.
    /// Null when the probe could not test it.
    public var hybridSupported: HybridSupported?
    public var pqOnlySupported: Bool?
    /// The leaf certificate's public key. The certificate is not kept.
    public var certificate: Certificate?
    public var ssh: Ssh?
    /// Why the probe did not finish; null when it did.
    public var errorClass: String?

    public init(
        checkedAt: String,
        tlsVersion: String? = nil,
        negotiatedGroup: String? = nil,
        hybridSupported: HybridSupported? = nil,
        pqOnlySupported: Bool? = nil,
        certificate: Certificate? = nil,
        ssh: Ssh? = nil,
        errorClass: String? = nil
    ) {
        self.checkedAt = checkedAt
        self.tlsVersion = tlsVersion
        self.negotiatedGroup = negotiatedGroup
        self.hybridSupported = hybridSupported
        self.pqOnlySupported = pqOnlySupported
        self.certificate = certificate
        self.ssh = ssh
        self.errorClass = errorClass
    }
}
