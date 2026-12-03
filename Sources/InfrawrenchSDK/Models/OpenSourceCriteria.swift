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

public struct OpenSourceCriteria: Codable, Hashable, Sendable {
    /// Stars the qualifying repository needs.
    public var minStars: Int
    /// Contributors it needs, anonymous included.
    public var minContributors: Int
    /// It must have been pushed to within this many days.
    public var activeWithinDays: Int
    /// How long a plan carries on after its project stops qualifying.
    public var graceDays: Int

    public init(
        minStars: Int,
        minContributors: Int,
        activeWithinDays: Int,
        graceDays: Int
    ) {
        self.minStars = minStars
        self.minContributors = minContributors
        self.activeWithinDays = activeWithinDays
        self.graceDays = graceDays
    }
}
