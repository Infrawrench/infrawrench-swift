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

/// One bar a repository did not meet. A newer server may add a value.
public enum OpenSourceShortfall: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
    case `private`
    case fork
    case archived
    case license
    case stars
    case contributors
    case inactive
    /// A value the API added after this SDK was generated. Kept rather than
    /// rejected, so a new server-side value cannot break decoding.
    case unrecognized(String)

    public init(rawValue: String) {
        switch rawValue {
        case "private": self = .`private`
        case "fork": self = .fork
        case "archived": self = .archived
        case "license": self = .license
        case "stars": self = .stars
        case "contributors": self = .contributors
        case "inactive": self = .inactive
        default: self = .unrecognized(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .`private`: return "private"
        case .fork: return "fork"
        case .archived: return "archived"
        case .license: return "license"
        case .stars: return "stars"
        case .contributors: return "contributors"
        case .inactive: return "inactive"
        case .unrecognized(let value): return value
        }
    }

    /// Every value the spec declares. `unrecognized` is deliberately absent.
    public static let allKnownCases: [OpenSourceShortfall] = [
        .`private`,
        .fork,
        .archived,
        .license,
        .stars,
        .contributors,
        .inactive,
    ]

    public init(from decoder: any Decoder) throws {
        self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}
