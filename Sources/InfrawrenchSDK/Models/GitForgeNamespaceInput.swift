/*
 * InfrawrenchSDK v1.134.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.134.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct GitForgeNamespaceInput: Codable, Hashable, Sendable {
    /// Letters, digits, dots, dashes and underscores; starts with a letter, digit
    /// or underscore; does not end in `.git`; not one of the forge's reserved
    /// names.
    public var slug: String

    public init(
        slug: String
    ) {
        self.slug = slug
    }
}
