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

public struct CodeCryptoSettings: Codable, Hashable, Sendable {
    /// Whether pull request checks carry the cryptography section: annotations
    /// for the RSA and elliptic-curve cryptography a pull request introduces, at
    /// `defaultNewClassicalSeverity`.
    public var prCheckEnabled: Bool

    public init(
        prCheckEnabled: Bool
    ) {
        self.prCheckEnabled = prCheckEnabled
    }
}
