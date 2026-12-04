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

public struct CodeCryptoRepositoryList: Codable, Hashable, Sendable {
    public struct Limits: Codable, Hashable, Sendable {
        public var maxRepositories: Int
        public var scanNowCooldownSeconds: Int

        public init(
            maxRepositories: Int,
            scanNowCooldownSeconds: Int
        ) {
            self.maxRepositories = maxRepositories
            self.scanNowCooldownSeconds = scanNowCooldownSeconds
        }
    }

    /// Whether this server has a GitHub App. Without one nothing is scanned.
    public var appConfigured: Bool
    public var repositories: [CodeCryptoRepository]
    public var limits: Limits

    public init(
        appConfigured: Bool,
        repositories: [CodeCryptoRepository],
        limits: Limits
    ) {
        self.appConfigured = appConfigured
        self.repositories = repositories
        self.limits = limits
    }
}
