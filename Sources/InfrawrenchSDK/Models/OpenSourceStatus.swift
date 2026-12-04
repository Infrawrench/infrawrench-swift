/*
 * InfrawrenchSDK v1.139.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.139.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct OpenSourceStatus: Codable, Hashable, Sendable {
    public struct GithubOrganization: Codable, Hashable, Sendable {
        public var installationId: Int
        public var login: String?

        public init(
            installationId: Int,
            login: String? = nil
        ) {
            self.installationId = installationId
            self.login = login
        }
    }

    public var criteria: OpenSourceCriteria
    /// The organisation's plan, current or past; null when it never had one.
    public var program: OpenSourcePlan?
    /// Whether this server has a GitHub App to verify through.
    public var githubAppConfigured: Bool
    /// The GitHub organisations this organisation has connected the GitHub App
    /// to: what it can verify through. Personal accounts are left out.
    public var githubOrganizations: [GithubOrganization]

    public init(
        criteria: OpenSourceCriteria,
        program: OpenSourcePlan? = nil,
        githubAppConfigured: Bool,
        githubOrganizations: [GithubOrganization]
    ) {
        self.criteria = criteria
        self.program = program
        self.githubAppConfigured = githubAppConfigured
        self.githubOrganizations = githubOrganizations
    }
}
