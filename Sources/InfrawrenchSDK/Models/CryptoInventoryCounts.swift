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

public struct CryptoInventoryCounts: Codable, Hashable, Sendable {
    public struct ByStatus: Codable, Hashable, Sendable {
        public var vulnerable: Int
        public var hybrid: Int
        public var pq: Int
        public var notAffected: Int
        public var unknown: Int

        public init(
            vulnerable: Int,
            hybrid: Int,
            pq: Int,
            notAffected: Int,
            unknown: Int
        ) {
            self.vulnerable = vulnerable
            self.hybrid = hybrid
            self.pq = pq
            self.notAffected = notAffected
            self.unknown = unknown
        }

        private enum CodingKeys: String, CodingKey {
            case vulnerable = "vulnerable"
            case hybrid = "hybrid"
            case pq = "pq"
            case notAffected = "not-affected"
            case unknown = "unknown"
        }
    }

    public struct ByPriority: Codable, Hashable, Sendable {
        public var 1: Int
        public var 2: Int
        public var 3: Int
        public var 4: Int

        public init(
            1: Int,
            2: Int,
            3: Int,
            4: Int
        ) {
            self.1 = 1
            self.2 = 2
            self.3 = 3
            self.4 = 4
        }
    }

    public struct BySource: Codable, Hashable, Sendable {
        public var infrastructure: Int
        public var endpoint: Int
        public var heldKey: Int

        public init(
            infrastructure: Int,
            endpoint: Int,
            heldKey: Int
        ) {
            self.infrastructure = infrastructure
            self.endpoint = endpoint
            self.heldKey = heldKey
        }

        private enum CodingKeys: String, CodingKey {
            case infrastructure = "infrastructure"
            case endpoint = "endpoint"
            case heldKey = "held-key"
        }
    }

    public var total: Int
    public var byStatus: ByStatus
    public var byPriority: ByPriority
    public var bySource: BySource

    public init(
        total: Int,
        byStatus: ByStatus,
        byPriority: ByPriority,
        bySource: BySource
    ) {
        self.total = total
        self.byStatus = byStatus
        self.byPriority = byPriority
        self.bySource = bySource
    }
}
