/*
 * InfrawrenchSDK v1.134.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.134.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct OffboardingProgress: Codable, Hashable, Sendable {
    /// Rows on the checklist, rejected matches excluded.
    public var total: Int
    /// Done, skipped or gone.
    public var resolved: Int
    public var open: Int
    public var failed: Int
    /// Possible matches still waiting for a person to confirm or reject them.
    public var unconfirmed: Int

    public init(
        total: Int,
        resolved: Int,
        open: Int,
        failed: Int,
        unconfirmed: Int
    ) {
        self.total = total
        self.resolved = resolved
        self.open = open
        self.failed = failed
        self.unconfirmed = unconfirmed
    }
}
