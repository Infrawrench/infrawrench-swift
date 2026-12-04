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

/// `client.apiKeys`
public final class ApiKeysNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport
    /// `client.apiKeys.revoke`
    public let revoke: ApiKeysRevokeNamespace

    init(transport: ApiTransport) {
        self.transport = transport
        self.revoke = ApiKeysRevokeNamespace(transport: transport)
    }

    /// Create an API key (plaintext returned once)
    ///
    /// _Requires permission: `apikeys:write`._
    ///
    /// POST /api/org/{orgId}/api-keys
    ///
    /// Raises on 400: Bad request
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func create(
        orgId: String? = nil,
        body: CreateApiKeyRequest,
        options: RequestOptions? = nil
    ) async throws -> CreatedApiKey {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/api-keys",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// List API keys (no plaintext)
    ///
    /// _Requires permission: `apikeys:read`._
    ///
    /// GET /api/org/{orgId}/api-keys
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func list(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> [ApiKey] {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/api-keys",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Rotate an API key (revokes old, returns new)
    ///
    /// _Requires permission: `apikeys:write`._
    ///
    /// POST /api/org/{orgId}/api-keys/{id}/rotate
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func rotate(
        orgId: String? = nil,
        id: String,
        options: RequestOptions? = nil
    ) async throws -> CreatedApiKey {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/api-keys/{id}/rotate",
                pathParameters: ["orgId": orgId?.parameterValue, "id": id.parameterValue]
            ),
            options: options
        )
    }
}

/// `client.apiKeys.revoke`
public final class ApiKeysRevokeNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Revoke an API key you hold
    ///
    /// Revokes the key in the body, whichever organization it belongs to. No
    /// credentials are needed: holding the key is the authorization, so anyone
    /// who finds a leaked key can end its access at once. The organization's
    /// audit log records the revocation.
    ///
    /// POST /api/api-keys/revoke
    public func create(
        body: RevokeApiKeyByPossessionRequest,
        options: RequestOptions? = nil
    ) async throws -> RevokeApiKeyByPossessionResult {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/api-keys/revoke",
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Revoke an API key
    ///
    /// _Requires permission: `apikeys:write`._
    ///
    /// POST /api/org/{orgId}/api-keys/{id}/revoke
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func postOrgOrgIdApiKeysIdRevoke(
        orgId: String? = nil,
        id: String,
        options: RequestOptions? = nil
    ) async throws -> Ok {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/api-keys/{id}/revoke",
                pathParameters: ["orgId": orgId?.parameterValue, "id": id.parameterValue]
            ),
            options: options
        )
    }
}
