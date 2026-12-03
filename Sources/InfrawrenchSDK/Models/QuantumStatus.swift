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

/// `vulnerable`: RSA, DSA, Diffie-Hellman and elliptic-curve algorithms.
/// `hybrid`: a classical and a post-quantum algorithm together. `pq`:
/// post-quantum only. `not-affected`: symmetric ciphers and hashes. `unknown`:
/// the algorithm could not be read, which is never counted as safe.
public enum QuantumStatus: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
    case vulnerable
    case hybrid
    case pq
    case notAffected
    case unknown
    /// A value the API added after this SDK was generated. Kept rather than
    /// rejected, so a new server-side value cannot break decoding.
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
    public static let allKnownCases: [QuantumStatus] = [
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
