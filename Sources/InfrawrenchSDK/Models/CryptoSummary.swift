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

public struct CryptoSummary: Codable, Hashable, Sendable {
    public struct Endpoints: Codable, Hashable, Sendable {
        public struct ByStatus: Codable, Hashable, Sendable {
            public var vulnerable: Int
            public var unknown: Int
            public var hybrid: Int
            public var pq: Int
            public var unreachable: Int
            public var notProbed: Int

            public init(
                vulnerable: Int,
                unknown: Int,
                hybrid: Int,
                pq: Int,
                unreachable: Int,
                notProbed: Int
            ) {
                self.vulnerable = vulnerable
                self.unknown = unknown
                self.hybrid = hybrid
                self.pq = pq
                self.unreachable = unreachable
                self.notProbed = notProbed
            }

            private enum CodingKeys: String, CodingKey {
                case vulnerable = "vulnerable"
                case unknown = "unknown"
                case hybrid = "hybrid"
                case pq = "pq"
                case unreachable = "unreachable"
                case notProbed = "not-probed"
            }
        }

        public var total: Int
        public var byStatus: ByStatus
        /// Discovered endpoints past the organization's cap, which are not kept
        /// or probed.
        public var discoveredOmitted: Int

        public init(
            total: Int,
            byStatus: ByStatus,
            discoveredOmitted: Int
        ) {
            self.total = total
            self.byStatus = byStatus
            self.discoveredOmitted = discoveredOmitted
        }
    }

    public var counts: CryptoInventoryCounts
    public var dismissedCount: Int
    public var endpoints: Endpoints
    public var probingEnabled: Bool
    public var timeline: CryptoTimeline
    public var generatedAt: String

    public init(
        counts: CryptoInventoryCounts,
        dismissedCount: Int,
        endpoints: Endpoints,
        probingEnabled: Bool,
        timeline: CryptoTimeline,
        generatedAt: String
    ) {
        self.counts = counts
        self.dismissedCount = dismissedCount
        self.endpoints = endpoints
        self.probingEnabled = probingEnabled
        self.timeline = timeline
        self.generatedAt = generatedAt
    }
}
