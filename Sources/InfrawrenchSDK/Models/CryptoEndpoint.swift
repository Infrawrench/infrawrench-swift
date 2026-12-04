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

public struct CryptoEndpoint: Codable, Hashable, Sendable {
    public enum Protocol: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case tls
        case ssh
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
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

    public enum Origin: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case manual
        case discovered
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "manual": self = .manual
            case "discovered": self = .discovered
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .manual: return "manual"
            case .discovered: return "discovered"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Origin] = [
            .manual,
            .discovered,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public struct Resource2: Codable, Hashable, Sendable {
        public var pluginId: String
        public var accountId: String
        public var resourceTypeId: String
        public var resourceId: String
        public var field: String
        public var displayName: String
        /// How many resources name this endpoint; this is the first of them.
        public var count: Int

        public init(
            pluginId: String,
            accountId: String,
            resourceTypeId: String,
            resourceId: String,
            field: String,
            displayName: String,
            count: Int
        ) {
            self.pluginId = pluginId
            self.accountId = accountId
            self.resourceTypeId = resourceTypeId
            self.resourceId = resourceId
            self.field = field
            self.displayName = displayName
            self.count = count
        }
    }

    public var id: String
    public var host: String
    public var port: Int
    public var `protocol`: Protocol
    /// `manual`: added by hand. `discovered`: read from a synced resource, or an
    /// SSH host the organization already connects to.
    public var origin: Origin
    /// A disabled endpoint is listed and never probed.
    public var enabled: Bool
    public var resource: Resource2?
    public var createdAt: String
    public var createdBy: String?
    public var status: CryptoEndpointStatus
    public var latestProbe: CryptoEndpointProbe?

    public init(
        id: String,
        host: String,
        port: Int,
        `protocol`: Protocol,
        origin: Origin,
        enabled: Bool,
        resource: Resource2? = nil,
        createdAt: String,
        createdBy: String? = nil,
        status: CryptoEndpointStatus,
        latestProbe: CryptoEndpointProbe? = nil
    ) {
        self.id = id
        self.host = host
        self.port = port
        self.`protocol` = `protocol`
        self.origin = origin
        self.enabled = enabled
        self.resource = resource
        self.createdAt = createdAt
        self.createdBy = createdBy
        self.status = status
        self.latestProbe = latestProbe
    }
}
