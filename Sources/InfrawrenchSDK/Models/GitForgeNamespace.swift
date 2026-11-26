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

public struct GitForgeNamespace: Codable, Hashable, Sendable {
    /// The first path segment of every repository URL, as its owner spelled it.
    public var slug: String
    /// The namespace's page on the forge.
    public var url: String
    public var defaultVisibility: GitForgeVisibility
    public var createdAt: String
    public var renamedAt: String?

    public init(
        slug: String,
        url: String,
        defaultVisibility: GitForgeVisibility,
        createdAt: String,
        renamedAt: String? = nil
    ) {
        self.slug = slug
        self.url = url
        self.defaultVisibility = defaultVisibility
        self.createdAt = createdAt
        self.renamedAt = renamedAt
    }
}
