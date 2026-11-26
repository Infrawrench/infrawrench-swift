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

public struct OffboardingStartInput: Codable, Hashable, Sendable {
    /// The email address the person signed in with.
    public var email: String
    /// Handles and other addresses providers know them by (a GitHub login, an old
    /// domain).
    public var aliases: [String]?
    public var note: String?

    public init(
        email: String,
        aliases: [String]? = nil,
        note: String? = nil
    ) {
        self.email = email
        self.aliases = aliases
        self.note = note
    }
}
