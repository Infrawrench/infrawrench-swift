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

public struct GitForgeLimits: Codable, Hashable, Sendable {
    /// How many private repositories the plan allows. Null is no limit.
    public var privateRepositories: Int?
    /// Bytes of private repositories at which pushes to them are refused.
    public var privateStorageBytes: Double
    /// Bytes of private repositories that cost nothing. Storage between this and
    /// `privateStorageBytes` is metered; where the two are equal nothing is.
    public var includedStorageBytes: Double

    public init(
        privateRepositories: Int? = nil,
        privateStorageBytes: Double,
        includedStorageBytes: Double
    ) {
        self.privateRepositories = privateRepositories
        self.privateStorageBytes = privateStorageBytes
        self.includedStorageBytes = includedStorageBytes
    }
}
