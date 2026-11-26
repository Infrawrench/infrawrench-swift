/*
 * InfrawrenchSDK v1.132.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.132.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct OffboardingActionResult: Codable, Hashable, Sendable {
    /// The row after the action. A provider that refused leaves it `failed` with
    /// `lastError`; the call itself still answers 200, because the checklist
    /// recorded the outcome.
    public var item: OffboardingItem
    /// What the provider said happens next, when it said anything.
    public var message: String?

    public init(
        item: OffboardingItem,
        message: String? = nil
    ) {
        self.item = item
        self.message = message
    }
}
