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

public struct CryptoForgeLink: Codable, Hashable, Sendable {
    /// Whether the organization has a namespace on git.infrawrench.com.
    public var connected: Bool
    /// The namespace's Cryptography page on the forge. Null when not connected,
    /// or when the caller lacks `git:read`.
    public var url: String?

    public init(
        connected: Bool,
        url: String? = nil
    ) {
        self.connected = connected
        self.url = url
    }
}
