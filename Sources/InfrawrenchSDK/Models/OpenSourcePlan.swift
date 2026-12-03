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

public struct OpenSourcePlan: Codable, Hashable, Sendable {
    public enum Status: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case active
        case ending
        case ended
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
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

    public struct Repository: Codable, Hashable, Sendable {
        public var fullName: String
        public var stars: Int
        /// Null when GitHub's contributor list is too large to count, which
        /// clears the bar.
        public var contributors: Int?
        /// The SPDX identifier GitHub detected.
        public var license: String

        public init(
            fullName: String,
            stars: Int,
            contributors: Int? = nil,
            license: String
        ) {
            self.fullName = fullName
            self.stars = stars
            self.contributors = contributors
            self.license = license
        }
    }

    /// `active`; `ending` when the project no longer qualifies and the plan
    /// carries on until `endsAt`; `ended` once it has (or the organisation's own
    /// GitHub connection was dropped and the grace ran out). A newer server may
    /// add a value.
    public var status: Status
    /// The GitHub organisation the plan was verified through, as of the last
    /// check.
    public var githubLogin: String
    /// The repository that qualified it, as of the last check.
    public var repository: Repository
    public var verifiedAt: String
    /// When GitHub was last asked and answered.
    public var checkedAt: String
    /// When an `ending` plan ends, or when an `ended` one did.
    public var endsAt: String?
    /// Why the project stopped qualifying, as a sentence. Null while active.
    public var endReason: String?

    public init(
        status: Status,
        githubLogin: String,
        repository: Repository,
        verifiedAt: String,
        checkedAt: String,
        endsAt: String? = nil,
        endReason: String? = nil
    ) {
        self.status = status
        self.githubLogin = githubLogin
        self.repository = repository
        self.verifiedAt = verifiedAt
        self.checkedAt = checkedAt
        self.endsAt = endsAt
        self.endReason = endReason
    }
}
