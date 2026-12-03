/*
 * InfrawrenchSDK v1.138.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.138.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

/// The cryptography section: RSA and elliptic-curve cryptography the pull request
/// introduces, found by static analysis of the changed files. Absent when the
/// organization turned the section off, and on checks made before it existed.
public struct PrCheckCryptoSection: Codable, Hashable, Sendable {
    public enum Severity: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case note
        case shouldFix
        case mustFix
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "note": self = .note
            case "should-fix": self = .shouldFix
            case "must-fix": self = .mustFix
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .note: return "note"
            case .shouldFix: return "should-fix"
            case .mustFix: return "must-fix"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Severity] = [
            .note,
            .shouldFix,
            .mustFix,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public struct Introduced: Codable, Hashable, Sendable {
        public enum Usage: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case keyExchange
            case encryption
            case signature
            case certificate
            case storedKey
            case sshHostKey
            case sshUserKey
            case library
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "key-exchange": self = .keyExchange
                case "encryption": self = .encryption
                case "signature": self = .signature
                case "certificate": self = .certificate
                case "stored-key": self = .storedKey
                case "ssh-host-key": self = .sshHostKey
                case "ssh-user-key": self = .sshUserKey
                case "library": self = .library
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .keyExchange: return "key-exchange"
                case .encryption: return "encryption"
                case .signature: return "signature"
                case .certificate: return "certificate"
                case .storedKey: return "stored-key"
                case .sshHostKey: return "ssh-host-key"
                case .sshUserKey: return "ssh-user-key"
                case .library: return "library"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Usage] = [
                .keyExchange,
                .encryption,
                .signature,
                .certificate,
                .storedKey,
                .sshHostKey,
                .sshUserKey,
                .library,
            ]

            public init(from decoder: any Decoder) throws {
                self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                try container.encode(rawValue)
            }
        }

        public enum Status: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case vulnerable
            case hybrid
            case pq
            case notAffected
            case unknown
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "vulnerable": self = .vulnerable
                case "hybrid": self = .hybrid
                case "pq": self = .pq
                case "not-affected": self = .notAffected
                case "unknown": self = .unknown
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .vulnerable: return "vulnerable"
                case .hybrid: return "hybrid"
                case .pq: return "pq"
                case .notAffected: return "not-affected"
                case .unknown: return "unknown"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Status] = [
                .vulnerable,
                .hybrid,
                .pq,
                .notAffected,
                .unknown,
            ]

            public init(from decoder: any Decoder) throws {
                self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                try container.encode(rawValue)
            }
        }

        public enum Severity2: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case note
            case shouldFix
            case mustFix
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "note": self = .note
                case "should-fix": self = .shouldFix
                case "must-fix": self = .mustFix
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .note: return "note"
                case .shouldFix: return "should-fix"
                case .mustFix: return "must-fix"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Severity2] = [
                .note,
                .shouldFix,
                .mustFix,
            ]

            public init(from decoder: any Decoder) throws {
                self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                try container.encode(rawValue)
            }
        }

        public var assetKey: String
        public var path: String
        public var line: Int
        public var algorithm: String
        public var usage: Usage
        public var status: Status
        public var ruleId: String
        public var title: String
        /// The organization's severity for what is quantum-vulnerable; `note` for
        /// an algorithm that could not be read and for a dependency signal.
        public var severity: Severity2
        /// A private key committed in the pull request. Its type and place only.
        public var leakedPrivateKey: Bool

        public init(
            assetKey: String,
            path: String,
            line: Int,
            algorithm: String,
            usage: Usage,
            status: Status,
            ruleId: String,
            title: String,
            severity: Severity2,
            leakedPrivateKey: Bool
        ) {
            self.assetKey = assetKey
            self.path = path
            self.line = line
            self.algorithm = algorithm
            self.usage = usage
            self.status = status
            self.ruleId = ruleId
            self.title = title
            self.severity = severity
            self.leakedPrivateKey = leakedPrivateKey
        }
    }

    /// The organization's severity for newly introduced classical cryptography.
    public var severity: Severity
    /// Most severe first. Capped; `introducedCount` is not.
    public var introduced: [Introduced]
    public var introducedCount: Int
    public var filesScanned: Int
    /// Caps the section ran into: `changes`, `file-count`, `file-size`,
    /// `assets-per-file`, `findings`. Empty when every changed file the scanner
    /// has rules for was read.
    public var capsHit: [String]
    public var skippedCounts: [String: Int]

    public init(
        severity: Severity,
        introduced: [Introduced],
        introducedCount: Int,
        filesScanned: Int,
        capsHit: [String],
        skippedCounts: [String: Int]
    ) {
        self.severity = severity
        self.introduced = introduced
        self.introducedCount = introducedCount
        self.filesScanned = filesScanned
        self.capsHit = capsHit
        self.skippedCounts = skippedCounts
    }
}
