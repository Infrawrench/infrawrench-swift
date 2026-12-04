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

public struct BillingStatus: Codable, Hashable, Sendable {
    public struct OpenSource: Codable, Hashable, Sendable {
        public enum Status: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
            case active
            case ending
            case ended
            /// A value the API added after this SDK was generated. Kept rather
            /// than rejected, so a new server-side value cannot break decoding.
            case unrecognized(String)

            public init(rawValue: String) {
                switch rawValue {
                case "active": self = .active
                case "ending": self = .ending
                case "ended": self = .ended
                default: self = .unrecognized(rawValue)
                }
            }

            public var rawValue: String {
                switch self {
                case .active: return "active"
                case .ending: return "ending"
                case .ended: return "ended"
                case .unrecognized(let value): return value
                }
            }

            /// Every value the spec declares. `unrecognized` is deliberately absent.
            public static let allKnownCases: [Status] = [
                .active,
                .ending,
                .ended,
            ]

            public init(from decoder: any Decoder) throws {
                self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                try container.encode(rawValue)
            }
        }

        /// `active`; `ending` when the project no longer qualifies and the plan
        /// carries on until `endsAt`; `ended` once it has (or the organisation's
        /// own GitHub connection was dropped and the grace ran out). A newer
        /// server may add a value.
        public var status: Status
        public var githubLogin: String
        public var endsAt: String?

        public init(
            status: Status,
            githubLogin: String,
            endsAt: String? = nil
        ) {
            self.status = status
            self.githubLogin = githubLogin
            self.endsAt = endsAt
        }
    }

    /// Complimentary access: all paid perks, uncapped AI chat, never billed.
    /// Granted by the platform, or by a live open source plan (`openSource`).
    public var complimentary: Bool
    public var subscription: Subscription?
    public var capacity: CapacityStatus
    /// The organisation's open source plan while it is live (`active` or
    /// `ending`), else null. Absent from an older server.
    public var openSource: OpenSource?

    public init(
        complimentary: Bool,
        subscription: Subscription? = nil,
        capacity: CapacityStatus,
        openSource: OpenSource? = nil
    ) {
        self.complimentary = complimentary
        self.subscription = subscription
        self.capacity = capacity
        self.openSource = openSource
    }
}
