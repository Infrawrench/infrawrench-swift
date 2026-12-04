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

public struct CryptoEndpointUpdate: Codable, Hashable, Sendable {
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

    /// A hostname, `host:port`, or an `https://` URL (only its host and port are
    /// kept).
    public var host: String?
    /// Defaults to 443 for `tls` and 22 for `ssh`. A port in `host` wins.
    public var port: Int?
    public var `protocol`: Protocol?
    public var enabled: Bool?

    public init(
        host: String? = nil,
        port: Int? = nil,
        `protocol`: Protocol? = nil,
        enabled: Bool? = nil
    ) {
        self.host = host
        self.port = port
        self.`protocol` = `protocol`
        self.enabled = enabled
    }
}
