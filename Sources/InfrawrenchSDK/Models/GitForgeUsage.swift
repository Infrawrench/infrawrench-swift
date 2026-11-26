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

public struct GitForgeUsage: Codable, Hashable, Sendable {
    public var repositories: Int
    public var publicRepositories: Int
    public var privateRepositories: Int
    /// Bytes of every repository's packs.
    public var storageBytes: Double
    /// The part private repositories hold: what the limits count.
    public var privateStorageBytes: Double

    public init(
        repositories: Int,
        publicRepositories: Int,
        privateRepositories: Int,
        storageBytes: Double,
        privateStorageBytes: Double
    ) {
        self.repositories = repositories
        self.publicRepositories = publicRepositories
        self.privateRepositories = privateRepositories
        self.storageBytes = storageBytes
        self.privateStorageBytes = privateStorageBytes
    }
}
