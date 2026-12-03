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

public struct GitForgeRepository: Codable, Hashable, Sendable {
    public struct Ci: Codable, Hashable, Sendable {
        /// A CI run status (`passed`, `failed`, `running`, ...).
        public var status: String
        public var runId: String
        public var sha: String

        public init(
            status: String,
            runId: String,
            sha: String
        ) {
            self.status = status
            self.runId = runId
            self.sha = sha
        }
    }

    public var id: String
    public var name: String
    /// `namespace/name`.
    public var fullName: String
    /// The repository's page on the forge.
    public var url: String
    public var description: String?
    public var visibility: GitForgeVisibility
    public var archived: Bool
    public var isFork: Bool
    public var defaultBranch: String
    /// Null until something is pushed.
    public var pushedAt: String?
    /// The repository's open branch pages: its branches under review, and the
    /// ones forks propose to it.
    public var openBranches: Int
    public var openIssues: Int
    public var sizeBytes: Double
    /// The latest CI run of the default branch. Null when CI has not run there.
    public var ci: Ci?

    public init(
        id: String,
        name: String,
        fullName: String,
        url: String,
        description: String? = nil,
        visibility: GitForgeVisibility,
        archived: Bool,
        isFork: Bool,
        defaultBranch: String,
        pushedAt: String? = nil,
        openBranches: Int,
        openIssues: Int,
        sizeBytes: Double,
        ci: Ci? = nil
    ) {
        self.id = id
        self.name = name
        self.fullName = fullName
        self.url = url
        self.description = description
        self.visibility = visibility
        self.archived = archived
        self.isFork = isFork
        self.defaultBranch = defaultBranch
        self.pushedAt = pushedAt
        self.openBranches = openBranches
        self.openIssues = openIssues
        self.sizeBytes = sizeBytes
        self.ci = ci
    }
}
