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

public struct OpenSourceRepositoryCheck: Codable, Hashable, Sendable {
    public var fullName: String
    public var stars: Int
    /// Null when not counted: it was already short of stars, it went away
    /// mid-check, or its list is too large to count.
    public var contributors: Int?
    /// GitHub refused to list the contributors because the history is too large.
    /// Clears the contributor bar.
    public var contributorListTooLarge: Bool
    /// The SPDX identifier GitHub detected; `NOASSERTION` for one it could not
    /// name.
    public var license: String?
    public var pushedAt: String?
    /// Every bar it missed. Empty when it qualifies.
    public var shortfalls: [OpenSourceShortfall]

    public init(
        fullName: String,
        stars: Int,
        contributors: Int? = nil,
        contributorListTooLarge: Bool,
        license: String? = nil,
        pushedAt: String? = nil,
        shortfalls: [OpenSourceShortfall]
    ) {
        self.fullName = fullName
        self.stars = stars
        self.contributors = contributors
        self.contributorListTooLarge = contributorListTooLarge
        self.license = license
        self.pushedAt = pushedAt
        self.shortfalls = shortfalls
    }
}
