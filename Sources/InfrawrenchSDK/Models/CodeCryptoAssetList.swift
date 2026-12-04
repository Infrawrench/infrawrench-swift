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

public struct CodeCryptoAssetList: Codable, Hashable, Sendable {
    /// Most urgent first: priority, then status, then place. At most `limit`.
    public var assets: [CodeCryptoAsset]
    public var totalCount: Int
    public var counts: CryptoAssetCounts
    public var generatedAt: String

    public init(
        assets: [CodeCryptoAsset],
        totalCount: Int,
        counts: CryptoAssetCounts,
        generatedAt: String
    ) {
        self.assets = assets
        self.totalCount = totalCount
        self.counts = counts
        self.generatedAt = generatedAt
    }
}
