/*
 * InfrawrenchSDK v1.133.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.133.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

/// Terminal sessions only: work on this open pull request of one of the
/// organization's repositories on git.infrawrench.com. The session clones that
/// repository, checks out the pull request's head branch, can push that branch
/// and nothing else (a job token bound to the branch that lasts at most 6 hours,
/// renewed when the session is opened), starts the coding tool with the pull
/// request's title and body as its first prompt, and is recorded as the pull
/// request's agent. `repo` is ignored. Needs `git:write`. A pull request that is
/// missing, closed, from a fork or not the organization's is one refusal (400).
public struct AgentGitWork: Codable, Hashable, Sendable {
    /// The repository's namespace on the forge.
    public var owner: String
    /// The repository's name on the forge.
    public var repo: String
    /// The pull request's number.
    public var pull: Int

    public init(
        owner: String,
        repo: String,
        pull: Int
    ) {
        self.owner = owner
        self.repo = repo
        self.pull = pull
    }
}
