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

public struct CryptoEndpointList: Codable, Hashable, Sendable {
    public struct Limits: Codable, Hashable, Sendable {
        public var manualPerOrganization: Int
        public var discoveredPerOrganization: Int
        public var probeIntervalHours: Int
        public var probeNowCooldownSeconds: Int

        public init(
            manualPerOrganization: Int,
            discoveredPerOrganization: Int,
            probeIntervalHours: Int,
            probeNowCooldownSeconds: Int
        ) {
            self.manualPerOrganization = manualPerOrganization
            self.discoveredPerOrganization = discoveredPerOrganization
            self.probeIntervalHours = probeIntervalHours
            self.probeNowCooldownSeconds = probeNowCooldownSeconds
        }
    }

    public var endpoints: [CryptoEndpoint]
    public var probingEnabled: Bool
    public var discoveredOmitted: Int
    public var limits: Limits

    public init(
        endpoints: [CryptoEndpoint],
        probingEnabled: Bool,
        discoveredOmitted: Int,
        limits: Limits
    ) {
        self.endpoints = endpoints
        self.probingEnabled = probingEnabled
        self.discoveredOmitted = discoveredOmitted
        self.limits = limits
    }
}
