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

public struct CodeCryptoAsset: Codable, Hashable, Sendable {
    public enum Source: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case `static`
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "static": self = .`static`
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .`static`: return "static"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Source] = [
            .`static`,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public struct Location: Codable, Hashable, Sendable {
        public enum Kind: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case file
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "file": self = .file
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .file: return "file"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Kind] = [
                .file,
            ]

            public init(from decoder: any Decoder) throws {
                self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                try container.encode(rawValue)
            }
        }

        public var kind: Kind
        public var path: String
        public var line: Int
        public var column: Int

        public init(
            kind: Kind,
            path: String,
            line: Int,
            column: Int
        ) {
            self.kind = kind
            self.path = path
            self.line = line
            self.column = column
        }
    }

    public enum Usage: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case keyExchange
        case encryption
        case signature
        case certificate
        case storedKey
        case sshHostKey
        case sshUserKey
        case library
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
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

    public enum Confidence: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case confirmed
        case likely
        case possible
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "confirmed": self = .confirmed
            case "likely": self = .likely
            case "possible": self = .possible
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .confirmed: return "confirmed"
            case .likely: return "likely"
            case .possible: return "possible"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Confidence] = [
            .confirmed,
            .likely,
            .possible,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    /// The spec allows several shapes here. Decoding tries the branches in spec
    /// order, so the most specific match wins.
    public enum DetailValue: Codable, Hashable, Sendable {
        case string(String)
        case double(Double)
        case bool(Bool)
        /// A shape none of the branches above matched.
        case other(JSONValue)

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            if let value = try? container.decode(String.self) {
                self = .string(value)
                return
            }
            if let value = try? container.decode(Double.self) {
                self = .double(value)
                return
            }
            if let value = try? container.decode(Bool.self) {
                self = .bool(value)
                return
            }
            self = .other(try container.decode(JSONValue.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            switch self {
            case .string(let value): try container.encode(value)
            case .double(let value): try container.encode(value)
            case .bool(let value): try container.encode(value)
            case .other(let value): try container.encode(value)
            }
        }
    }

    /// The asset's stable identity, which a dismissal is recorded against: the
    /// file, the rule, the algorithm and the matched call, not the line, so code
    /// moving above it leaves it the same asset.
    public var key: String
    public var label: String
    /// Found by static analysis. A model's assessment is never mixed in.
    public var source: Source
    public var repositoryId: String
    public var repo: String
    public var commitSha: String
    /// The file at that commit on GitHub, at the line.
    public var url: String
    public var location: Location
    public var algorithm: String
    public var keySize: Int?
    public var curve: String?
    public var usage: Usage
    public var status: QuantumStatus
    public var priority: CryptoPriority
    public var confidence: Confidence
    /// The scanner rule that matched.
    public var ruleId: String
    /// What the scanner knows beyond the common fields: the matched call
    /// (`match`, at most 200 characters), the language, `leakedPrivateKey` for a
    /// committed private key. Never a key and never more of the file than the
    /// match.
    public var detail: [String: DetailValue?]
    public var dismissal: CryptoDismissal?

    public init(
        key: String,
        label: String,
        source: Source,
        repositoryId: String,
        repo: String,
        commitSha: String,
        url: String,
        location: Location,
        algorithm: String,
        keySize: Int? = nil,
        curve: String? = nil,
        usage: Usage,
        status: QuantumStatus,
        priority: CryptoPriority,
        confidence: Confidence,
        ruleId: String,
        detail: [String: DetailValue?],
        dismissal: CryptoDismissal? = nil
    ) {
        self.key = key
        self.label = label
        self.source = source
        self.repositoryId = repositoryId
        self.repo = repo
        self.commitSha = commitSha
        self.url = url
        self.location = location
        self.algorithm = algorithm
        self.keySize = keySize
        self.curve = curve
        self.usage = usage
        self.status = status
        self.priority = priority
        self.confidence = confidence
        self.ruleId = ruleId
        self.detail = detail
        self.dismissal = dismissal
    }
}
