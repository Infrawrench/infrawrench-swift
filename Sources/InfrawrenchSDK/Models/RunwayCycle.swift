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

public struct RunwayCycle: Codable, Hashable, Sendable {
    public var start: String
    /// When the allowance resets.
    public var end: String
    /// Usage projected at the end of the cycle at the current rate.
    public var projectedUsed: Double?
    public var projectedUtilization: Double?

    public init(
        start: String,
        end: String,
        projectedUsed: Double? = nil,
        projectedUtilization: Double? = nil
    ) {
        self.start = start
        self.end = end
        self.projectedUsed = projectedUsed
        self.projectedUtilization = projectedUtilization
    }
}
