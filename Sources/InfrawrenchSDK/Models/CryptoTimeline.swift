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

/// The published deadlines, each with the document it comes from.
public struct CryptoTimeline: Codable, Hashable, Sendable {
    public struct Nist: Codable, Hashable, Sendable {
        public struct Source: Codable, Hashable, Sendable {
            public var name: String
            public var title: String
            /// ISO date, or year and month.
            public var published: String
            public var url: String
            public var doi: String

            public init(
                name: String,
                title: String,
                published: String,
                url: String,
                doi: String
            ) {
                self.name = name
                self.title = title
                self.published = published
                self.url = url
                self.doi = doi
            }
        }

        public struct Milestone: Codable, Hashable, Sendable {
            public enum Action: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
                case deprecated
                case disallowed
                /// A value the API added after this SDK was generated. Kept
                /// rather than rejected, so a new server-side value cannot break
                /// decoding.
                case unrecognized(String)

                public init(rawValue: String) {
                    switch rawValue {
                    case "deprecated": self = .deprecated
                    case "disallowed": self = .disallowed
                    default: self = .unrecognized(rawValue)
                    }
                }

                public var rawValue: String {
                    switch self {
                    case .deprecated: return "deprecated"
                    case .disallowed: return "disallowed"
                    case .unrecognized(let value): return value
                    }
                }

                /// Every value the spec declares. `unrecognized` is deliberately absent.
                public static let allKnownCases: [Action] = [
                    .deprecated,
                    .disallowed,
                ]

                public init(from decoder: any Decoder) throws {
                    self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
                }

                public func encode(to encoder: any Encoder) throws {
                    var container = encoder.singleValueContainer()
                    try container.encode(rawValue)
                }
            }

            public var year: Int
            public var action: Action
            public var scope: String

            public init(
                year: Int,
                action: Action,
                scope: String
            ) {
                self.year = year
                self.action = action
                self.scope = scope
            }
        }

        public var source: Source
        public var deprecatedAfter: Int
        public var disallowedAfter: Int
        public var milestones: [Milestone]

        public init(
            source: Source,
            deprecatedAfter: Int,
            disallowedAfter: Int,
            milestones: [Milestone]
        ) {
            self.source = source
            self.deprecatedAfter = deprecatedAfter
            self.disallowedAfter = disallowedAfter
            self.milestones = milestones
        }
    }

    /// NIST IR 8547 (final, 27 October 2026): quantum-vulnerable public-key
    /// cryptography is deprecated after 2030 and disallowed after 2035, whatever
    /// the key size.
    public var nist: Nist
    public var usFederal: CryptoDeadlineSet
    public var cnsa: CryptoDeadlineSet

    public init(
        nist: Nist,
        usFederal: CryptoDeadlineSet,
        cnsa: CryptoDeadlineSet
    ) {
        self.nist = nist
        self.usFederal = usFederal
        self.cnsa = cnsa
    }
}
