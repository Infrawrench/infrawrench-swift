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

public struct CodeCryptoRepository: Codable, Hashable, Sendable {
    public var id: String
    /// The GitHub App installation the repository is read through.
    public var installationId: Int
    /// `owner/name`.
    public var repo: String
    /// A repository that is off stays listed, keeps its last scan and is not
    /// rescanned.
    public var enabled: Bool
    public var defaultBranch: String?
    public var counts: CryptoAssetCounts
    public var dismissedCount: Int
    /// Private keys committed to the repository, among the live assets. Each is
    /// recorded by type and place only.
    public var leakedPrivateKeys: Int
    /// The newest finished scan, which the counts are of. Null before the first.
    public var lastScan: CodeCryptoScan?
    public var runningScan: CodeCryptoScan?
    /// Set between a scan being asked for and the scanner starting it.
    public var scanRequestedAt: String?
    /// Why the last look at the repository, or its last scan, failed.
    public var lastError: String?
    public var createdAt: String

    public init(
        id: String,
        installationId: Int,
        repo: String,
        enabled: Bool,
        defaultBranch: String? = nil,
        counts: CryptoAssetCounts,
        dismissedCount: Int,
        leakedPrivateKeys: Int,
        lastScan: CodeCryptoScan? = nil,
        runningScan: CodeCryptoScan? = nil,
        scanRequestedAt: String? = nil,
        lastError: String? = nil,
        createdAt: String
    ) {
        self.id = id
        self.installationId = installationId
        self.repo = repo
        self.enabled = enabled
        self.defaultBranch = defaultBranch
        self.counts = counts
        self.dismissedCount = dismissedCount
        self.leakedPrivateKeys = leakedPrivateKeys
        self.lastScan = lastScan
        self.runningScan = runningScan
        self.scanRequestedAt = scanRequestedAt
        self.lastError = lastError
        self.createdAt = createdAt
    }
}
