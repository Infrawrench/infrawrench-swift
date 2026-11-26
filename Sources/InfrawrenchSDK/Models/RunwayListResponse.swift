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

public struct RunwayListResponse: Codable, Hashable, Sendable {
    /// Every declared usage with a reading, soonest to run out first.
    public var rows: [RunwayRow]
    /// The organization's runway alert threshold, in days.
    public var runwayDays: Int
    /// The organization's monthly allowance alert threshold, as a fraction.
    public var allowanceThreshold: Double
    /// How far back the trend looks, in days.
    public var windowDays: Int

    public init(
        rows: [RunwayRow],
        runwayDays: Int,
        allowanceThreshold: Double,
        windowDays: Int
    ) {
        self.rows = rows
        self.runwayDays = runwayDays
        self.allowanceThreshold = allowanceThreshold
        self.windowDays = windowDays
    }
}
