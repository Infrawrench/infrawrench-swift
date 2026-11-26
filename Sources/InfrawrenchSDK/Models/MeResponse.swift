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

public struct MeResponse: Codable, Hashable, Sendable {
    public var userId: String
    public var email: String
    public var role: RoleSummary?
    public var permissions: [Permission]
    public var costVisibility: CostVisibilitySummary?
    /// Whether the organisation has Git (git.infrawrench.com) turned on. While it
    /// is false, the `git:` permissions grant nothing and the Git routes answer
    /// 404. Absent means on.
    public var gitEnabled: Bool?

    public init(
        userId: String,
        email: String,
        role: RoleSummary? = nil,
        permissions: [Permission],
        costVisibility: CostVisibilitySummary? = nil,
        gitEnabled: Bool? = nil
    ) {
        self.userId = userId
        self.email = email
        self.role = role
        self.permissions = permissions
        self.costVisibility = costVisibility
        self.gitEnabled = gitEnabled
    }
}
