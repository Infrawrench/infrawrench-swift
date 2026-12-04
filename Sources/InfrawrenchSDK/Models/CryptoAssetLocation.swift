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

/// The spec allows several shapes here. Decoding tries the branches in spec
/// order, so the most specific match wins.
public enum CryptoAssetLocation: Codable, Hashable, Sendable {
    public struct CryptoAssetLocationObject: Codable, Hashable, Sendable {
        public enum Kind: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case resource
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "resource": self = .resource
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .resource: return "resource"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Kind] = [
                .resource,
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
        public var pluginId: String
        public var accountId: String
        public var resourceTypeId: String
        public var resourceId: String
        /// The flagged field or output the value was read from.
        public var field: String?
        public var displayName: String?

        public init(
            kind: Kind,
            pluginId: String,
            accountId: String,
            resourceTypeId: String,
            resourceId: String,
            field: String? = nil,
            displayName: String? = nil
        ) {
            self.kind = kind
            self.pluginId = pluginId
            self.accountId = accountId
            self.resourceTypeId = resourceTypeId
            self.resourceId = resourceId
            self.field = field
            self.displayName = displayName
        }
    }

    public struct CryptoAssetLocationObject2: Codable, Hashable, Sendable {
        public enum Kind: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case endpoint
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "endpoint": self = .endpoint
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .endpoint: return "endpoint"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Kind] = [
                .endpoint,
            ]

            public init(from decoder: any Decoder) throws {
                self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                try container.encode(rawValue)
            }
        }

        public enum Protocol: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case tls
            case ssh
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "tls": self = .tls
                case "ssh": self = .ssh
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .tls: return "tls"
                case .ssh: return "ssh"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Protocol] = [
                .tls,
                .ssh,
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
        public var host: String
        public var port: Int
        public var `protocol`: Protocol

        public init(
            kind: Kind,
            host: String,
            port: Int,
            `protocol`: Protocol
        ) {
            self.kind = kind
            self.host = host
            self.port = port
            self.`protocol` = `protocol`
        }
    }

    public struct CryptoAssetLocationObject3: Codable, Hashable, Sendable {
        public enum Kind: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case heldKey
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "held-key": self = .heldKey
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .heldKey: return "held-key"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Kind] = [
                .heldKey,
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
        /// Which store holds the key: `ssh-keys`, `trusted-ssh-hosts`,
        /// `ssh-tunnels`.
        public var store: String
        public var id: String
        public var label: String?

        public init(
            kind: Kind,
            store: String,
            id: String,
            label: String? = nil
        ) {
            self.kind = kind
            self.store = store
            self.id = id
            self.label = label
        }
    }

    case object(CryptoAssetLocationObject)
    case object2(CryptoAssetLocationObject2)
    case object3(CryptoAssetLocationObject3)
    /// A shape none of the branches above matched.
    case other(JSONValue)

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(CryptoAssetLocationObject.self) {
            self = .object(value)
            return
        }
        if let value = try? container.decode(CryptoAssetLocationObject2.self) {
            self = .object2(value)
            return
        }
        if let value = try? container.decode(CryptoAssetLocationObject3.self) {
            self = .object3(value)
            return
        }
        self = .other(try container.decode(JSONValue.self))
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .object(let value): try container.encode(value)
        case .object2(let value): try container.encode(value)
        case .object3(let value): try container.encode(value)
        case .other(let value): try container.encode(value)
        }
    }
}
