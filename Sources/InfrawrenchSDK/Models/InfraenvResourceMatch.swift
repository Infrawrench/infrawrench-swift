/*
 * InfrawrenchSDK v1.131.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.131.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

/// For a by-name reference, what it matched on, substitutions filled in.
public struct InfraenvResourceMatch: Codable, Hashable, Sendable {
    public var pluginId: String
    public var resourceTypeId: String
    public var name: String
    public var account: String?

    public init(
        pluginId: String,
        resourceTypeId: String,
        name: String,
        account: String? = nil
    ) {
        self.pluginId = pluginId
        self.resourceTypeId = resourceTypeId
        self.name = name
        self.account = account
    }
}
