/*
 * InfrawrenchSDK v1.133.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.133.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct RunwayPoint: Codable, Hashable, Sendable {
    public var observedAt: String
    public var used: Double
    public var limit: Double

    public init(
        observedAt: String,
        used: Double,
        limit: Double
    ) {
        self.observedAt = observedAt
        self.used = used
        self.limit = limit
    }
}
