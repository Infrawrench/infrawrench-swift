/*
 * InfrawrenchSDK v1.135.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.135.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct GitForgeOverview: Codable, Hashable, Sendable {
    public enum Plan: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case free
        case paid
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "free": self = .free
            case "paid": self = .paid
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .free: return "free"
            case .paid: return "paid"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Plan] = [
            .free,
            .paid,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    /// The forge's origin.
    public var forgeUrl: String
    /// Null until someone with `git:admin` claims one.
    public var namespace: GitForgeNamespace?
    public var plan: Plan
    public var limits: GitForgeLimits
    public var usage: GitForgeUsage
    /// The caller may claim a name on the reserved list: a platform admin, for
    /// Infrawrench's own organisation.
    public var reservedNamesAllowed: Bool?

    public init(
        forgeUrl: String,
        namespace: GitForgeNamespace? = nil,
        plan: Plan,
        limits: GitForgeLimits,
        usage: GitForgeUsage,
        reservedNamesAllowed: Bool? = nil
    ) {
        self.forgeUrl = forgeUrl
        self.namespace = namespace
        self.plan = plan
        self.limits = limits
        self.usage = usage
        self.reservedNamesAllowed = reservedNamesAllowed
    }
}
