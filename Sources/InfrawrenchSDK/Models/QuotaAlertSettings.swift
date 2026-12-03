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

public struct QuotaAlertSettings: Codable, Hashable, Sendable {
    /// Whether the poller sends quota and capacity runway alerts for this
    /// organization at all.
    public var enabled: Bool
    /// Utilisation fraction at or above which a quota alerts. Default 0.8.
    /// Bounded below at 0.5 (a lower threshold makes every quota critical) and
    /// above at 0.99 (at 1.0 the provider is already refusing requests, so the
    /// alert reports an outage rather than warning about one). Values outside the
    /// range are rejected, not clamped.
    public var threshold: Double
    /// Capacity runway: alert when a resource will reach its limit within this
    /// many days on a clean trend. Default 14, from 1 to 90.
    public var runwayDays: Int
    /// Capacity runway: alert when a monthly allowance is at this fraction of its
    /// limit, or is projected past the whole of it before the cycle resets.
    /// Default 0.8, from 0.5 to 0.99.
    public var allowanceThreshold: Double
    /// When the organization's quota alert scan last completed, or null before
    /// the first. Owned by the poller's cooldown claim; not writable through this
    /// API.
    public var lastNotifiedAt: String?

    public init(
        enabled: Bool,
        threshold: Double,
        runwayDays: Int,
        allowanceThreshold: Double,
        lastNotifiedAt: String? = nil
    ) {
        self.enabled = enabled
        self.threshold = threshold
        self.runwayDays = runwayDays
        self.allowanceThreshold = allowanceThreshold
        self.lastNotifiedAt = lastNotifiedAt
    }
}
