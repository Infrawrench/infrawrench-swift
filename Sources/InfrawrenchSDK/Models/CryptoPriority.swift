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

/// 1: key exchange and encryption (what is recorded today is decrypted later). 2:
/// long-lived signing roots, certificates, SSH host keys and stored keys. 3:
/// short-lived authentication signatures. 4: inventory signals, and everything
/// already hybrid or post-quantum.
public typealias CryptoPriority = Double
