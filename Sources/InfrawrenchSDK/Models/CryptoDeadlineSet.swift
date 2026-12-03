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

public struct CryptoDeadlineSet: Codable, Hashable, Sendable {
    public struct Source: Codable, Hashable, Sendable {
        public var name: String
        public var title: String
        /// ISO date, or year and month.
        public var published: String
        public var url: String

        public init(
            name: String,
            title: String,
            published: String,
            url: String
        ) {
            self.name = name
            self.title = title
            self.published = published
            self.url = url
        }
    }

    public struct Milestone: Codable, Hashable, Sendable {
        public var date: String
        public var action: String

        public init(
            date: String,
            action: String
        ) {
            self.date = date
            self.action = action
        }
    }

    public var source: Source
    /// Who the dates bind.
    public var scope: String
    public var milestones: [Milestone]

    public init(
        source: Source,
        scope: String,
        milestones: [Milestone]
    ) {
        self.source = source
        self.scope = scope
        self.milestones = milestones
    }
}
