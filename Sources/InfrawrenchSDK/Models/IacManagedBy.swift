/*
 * InfrawrenchSDK v1.135.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.135.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct IacManagedBy: Codable, Hashable, Sendable {
    /// `<namespace>/<repository>` on git.infrawrench.com.
    public var repository: String
    /// The Terraform root, relative to the repository. Empty for its top.
    public var rootPath: String
    public var workspace: String
    /// The resource's address in that workspace's state.
    public var address: String
    /// The workspace's page on git.infrawrench.com.
    public var url: String

    public init(
        repository: String,
        rootPath: String,
        workspace: String,
        address: String,
        url: String
    ) {
        self.repository = repository
        self.rootPath = rootPath
        self.workspace = workspace
        self.address = address
        self.url = url
    }
}
