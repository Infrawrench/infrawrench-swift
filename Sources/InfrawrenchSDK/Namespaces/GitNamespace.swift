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

/// `client.git`
public final class GitNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// The organisation's namespace on git.infrawrench.com and its usage
    ///
    /// The namespace (null until claimed), the plan's limits for private
    /// repositories and their storage, and what the namespace uses. Public
    /// repositories are free and count toward no limit.
    ///
    /// _Requires permission: `git:read`._
    ///
    /// GET /api/org/{orgId}/git
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func get(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> GitForgeOverview {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/git",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Claim or rename the organisation's namespace
    ///
    /// Claims the namespace when the organisation has none, renames it otherwise.
    /// A rename moves no repository, and URLs under the old name stop resolving.
    /// 400 when the name breaks the forge's rules or is reserved, 409 when
    /// someone has it.
    ///
    /// _Requires permission: `git:admin`._
    ///
    /// PUT /api/org/{orgId}/git/namespace
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// Raises on 409: Conflict
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func namespace(
        orgId: String? = nil,
        body: GitForgeNamespaceInput,
        options: RequestOptions? = nil
    ) async throws -> GitForgeNamespace {
        return try await transport.send(
            RequestSpec(
                method: "PUT",
                path: "/api/org/{orgId}/git/namespace",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// The organisation's repositories on git.infrawrench.com
    ///
    /// Most recently pushed first, private ones included, each with its open pull
    /// requests and the latest CI run of its default branch. At most 500; the
    /// forge lists the rest.
    ///
    /// _Requires permission: `git:read`._
    ///
    /// GET /api/org/{orgId}/git/repositories
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func repositories(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> GitForgeRepositoryList {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/git/repositories",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Set what a new repository starts as
    ///
    /// 404 until the organisation has claimed a namespace.
    ///
    /// _Requires permission: `git:admin`._
    ///
    /// PUT /api/org/{orgId}/git/settings
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func settings(
        orgId: String? = nil,
        body: GitForgeSettingsInput,
        options: RequestOptions? = nil
    ) async throws -> GitForgeNamespace {
        return try await transport.send(
            RequestSpec(
                method: "PUT",
                path: "/api/org/{orgId}/git/settings",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }
}
