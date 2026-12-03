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

public struct CodeCryptoDismissalCreate: Codable, Hashable, Sendable {
    public var repositoryId: String
    /// An asset's `key`, as the asset list returns it.
    public var assetKey: String
    public var reason: String?

    public init(
        repositoryId: String,
        assetKey: String,
        reason: String? = nil
    ) {
        self.repositoryId = repositoryId
        self.assetKey = assetKey
        self.reason = reason
    }
}
