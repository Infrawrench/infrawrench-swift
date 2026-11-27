/*
 * InfrawrenchSDK v1.136.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.136.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct InfraenvResourceDescription: Codable, Hashable, Sendable {
    /// client-core `infraenvReferenceKey` of the expanded reference: how an
    /// editor matches a row to its description.
    public var ref: String
    /// The resource named by id, or the one a by-name reference found.
    public var resourceId: String?
    public var match: InfraenvResourceMatch?
    /// For a by-name reference, how many resources matched; only 1 resolves.
    public var matches: Int?
    public var output: String
    /// False when the organization has no such resource (deleted, a typo, or a
    /// name that matches several).
    public var found: Bool
    public var displayName: String?
    public var pluginId: String?
    public var pluginName: String?
    public var resourceTypeId: String?
    public var resourceTypeName: String?
    public var accountId: String?
    public var accountName: String?
    public var outputLabel: String?
    /// False when the resource's type does not declare this output.
    public var outputKnown: Bool
    public var sensitive: Bool

    public init(
        ref: String,
        resourceId: String? = nil,
        match: InfraenvResourceMatch? = nil,
        matches: Int? = nil,
        output: String,
        found: Bool,
        displayName: String? = nil,
        pluginId: String? = nil,
        pluginName: String? = nil,
        resourceTypeId: String? = nil,
        resourceTypeName: String? = nil,
        accountId: String? = nil,
        accountName: String? = nil,
        outputLabel: String? = nil,
        outputKnown: Bool,
        sensitive: Bool
    ) {
        self.ref = ref
        self.resourceId = resourceId
        self.match = match
        self.matches = matches
        self.output = output
        self.found = found
        self.displayName = displayName
        self.pluginId = pluginId
        self.pluginName = pluginName
        self.resourceTypeId = resourceTypeId
        self.resourceTypeName = resourceTypeName
        self.accountId = accountId
        self.accountName = accountName
        self.outputLabel = outputLabel
        self.outputKnown = outputKnown
        self.sensitive = sensitive
    }
}
