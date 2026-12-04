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

/// The key exchange the latest probe found. `unreachable`: the probe did not get
/// through (a private address, a refused connection, a timeout), which says
/// nothing about the endpoint's cryptography. `not-probed`: no probe has run yet.
public enum CryptoEndpointStatus: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
    case vulnerable
    case unknown
    case hybrid
    case pq
    case unreachable
    case notProbed
    /// A value the API added after this SDK was generated. Kept rather than
    /// rejected, so a new server-side value cannot break decoding.
    case unrecognized(String)

    public init(rawValue: String) {
        switch rawValue {
        case "vulnerable": self = .vulnerable
        case "unknown": self = .unknown
        case "hybrid": self = .hybrid
        case "pq": self = .pq
        case "unreachable": self = .unreachable
        case "not-probed": self = .notProbed
        default: self = .unrecognized(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .vulnerable: return "vulnerable"
        case .unknown: return "unknown"
        case .hybrid: return "hybrid"
        case .pq: return "pq"
        case .unreachable: return "unreachable"
        case .notProbed: return "not-probed"
        case .unrecognized(let value): return value
        }
    }

    /// Every value the spec declares. `unrecognized` is deliberately absent.
    public static let allKnownCases: [CryptoEndpointStatus] = [
        .vulnerable,
        .unknown,
        .hybrid,
        .pq,
        .unreachable,
        .notProbed,
    ]

    public init(from decoder: any Decoder) throws {
        self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}
