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

/// `client.crypto`
public final class CryptoNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport
    /// `client.crypto.code`
    public let code: CryptoCodeNamespace
    /// `client.crypto.dismissals`
    public let dismissals: CryptoDismissalsNamespace
    /// `client.crypto.endpoints`
    public let endpoints: CryptoEndpointsNamespace
    /// `client.crypto.settings`
    public let settings: CryptoSettingsNamespace

    init(transport: ApiTransport) {
        self.transport = transport
        self.code = CryptoCodeNamespace(transport: transport)
        self.dismissals = CryptoDismissalsNamespace(transport: transport)
        self.endpoints = CryptoEndpointsNamespace(transport: transport)
        self.settings = CryptoSettingsNamespace(transport: transport)
    }

    /// List cryptography assets
    ///
    /// Every place the inventory found public-key cryptography, most urgent
    /// first. Each asset names its source and is never merged with another
    /// source's. Assets the organization dismissed are left out unless
    /// `dismissed=true`, which lists those instead, each with its dismissal. SSH
    /// keys the organization holds are included only for a caller with
    /// `ssh-keys:read`.
    ///
    /// _Requires permission: `resources:read`._
    ///
    /// GET /api/org/{orgId}/crypto/assets
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    ///
    /// - Parameter priority: Only this priority. One of `1`, `2`, `3`, `4`.
    ///
    /// - Parameter accountId: Only assets on this account's resources.
    ///
    /// - Parameter dismissed: `true` lists the dismissed assets in place of the
    /// live ones. One of `true`, `false`.
    public func assets(
        orgId: String? = nil,
        source: CryptoInventorySource? = nil,
        status: QuantumStatus? = nil,
        priority: String? = nil,
        accountId: String? = nil,
        dismissed: String? = nil,
        limit: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> CryptoAssetList {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto/assets",
                pathParameters: ["orgId": orgId?.parameterValue],
                query: [QueryParameter("source", source), QueryParameter("status", status), QueryParameter("priority", priority), QueryParameter("accountId", accountId), QueryParameter("dismissed", dismissed), QueryParameter("limit", limit)]
            ),
            options: options
        )
    }

    /// Export the inventory as a CycloneDX CBOM
    ///
    /// The inventory as a CycloneDX 1.7 cryptography bill of materials. Every
    /// asset is in it, dismissed ones included: a dismissal is the organization's
    /// decision about an asset, not a statement that it is gone. What the scanner
    /// found in listed GitHub repositories is in it too, each file named
    /// `github.com/<owner>/<name>/<path>`; past 50,000 of those the rest are left
    /// out and the `X-Infrawrench-Code-Assets-Omitted` response header says how
    /// many. No key, certificate or secret is in the document.
    ///
    /// _Requires permission: `resources:read`._
    ///
    /// GET /api/org/{orgId}/crypto/cbom
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func cbom(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> String {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto/cbom",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Link to the code inventory on git.infrawrench.com
    ///
    /// Where the organization's repositories' cryptography inventory is shown:
    /// its namespace's Cryptography page on git.infrawrench.com. A link only. The
    /// forge decides who reads each repository, so this API never counts or lists
    /// what is behind it.
    ///
    /// _Requires permission: `resources:read`._
    ///
    /// GET /api/org/{orgId}/crypto/forge
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func forge(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> CryptoForgeLink {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto/forge",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Summarize the cryptography inventory
    ///
    /// Counts of the organization's public-key cryptography by quantum status,
    /// priority and source, the state of its endpoints, and the published
    /// deadlines with their sources. Computed from already-synced resource state,
    /// the keys Infrawrench holds and the latest endpoint probes; no provider API
    /// calls are made. `unknown` is its own bucket and is never folded into
    /// another.
    ///
    /// _Requires permission: `resources:read`._
    ///
    /// GET /api/org/{orgId}/crypto
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func get(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> CryptoSummary {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }
}

/// `client.crypto.code`
public final class CryptoCodeNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport
    /// `client.crypto.code.dismissals`
    public let dismissals: CryptoCodeDismissalsNamespace
    /// `client.crypto.code.repositories`
    public let repositories: CryptoCodeRepositoriesNamespace
    /// `client.crypto.code.settings`
    public let settings: CryptoCodeSettingsNamespace

    init(transport: ApiTransport) {
        self.transport = transport
        self.dismissals = CryptoCodeDismissalsNamespace(transport: transport)
        self.repositories = CryptoCodeRepositoriesNamespace(transport: transport)
        self.settings = CryptoCodeSettingsNamespace(transport: transport)
    }

    /// List cryptography found in GitHub repositories
    ///
    /// The assets of each listed repository's newest finished scan, most urgent
    /// first. Every one is a static finding. A committed private key is listed by
    /// its type and its place, with `detail.leakedPrivateKey`; nothing of the key
    /// is stored.
    ///
    /// _Requires permission: `resources:read`._
    ///
    /// GET /api/org/{orgId}/crypto/code/assets
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    ///
    /// - Parameter priority: One of `1`, `2`, `3`, `4`.
    ///
    /// - Parameter usage: One of `key-exchange`, `encryption`, `signature`,
    /// `certificate`, `stored-key`, `ssh-host-key`, `ssh-user-key`, `library`.
    ///
    /// - Parameter path: Only files whose path starts with this.
    ///
    /// - Parameter dismissed: `true` lists the dismissed assets in place of the
    /// live ones. One of `true`, `false`.
    public func assets(
        orgId: String? = nil,
        repositoryId: String? = nil,
        status: QuantumStatus? = nil,
        priority: String? = nil,
        usage: String? = nil,
        path: String? = nil,
        dismissed: String? = nil,
        limit: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> CodeCryptoAssetList {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto/code/assets",
                pathParameters: ["orgId": orgId?.parameterValue],
                query: [QueryParameter("repositoryId", repositoryId), QueryParameter("status", status), QueryParameter("priority", priority), QueryParameter("usage", usage), QueryParameter("path", path), QueryParameter("dismissed", dismissed), QueryParameter("limit", limit)]
            ),
            options: options
        )
    }
}

/// `client.crypto.code.dismissals`
public final class CryptoCodeDismissalsNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Dismiss a code asset
    ///
    /// Accept an asset in a repository. It leaves the list and the counts and
    /// stays dismissed through later scans. Idempotent. Audit-logged.
    ///
    /// _Requires permission: `resources:write`._
    ///
    /// POST /api/org/{orgId}/crypto/code/dismissals
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func create(
        orgId: String? = nil,
        body: CodeCryptoDismissalCreate,
        options: RequestOptions? = nil
    ) async throws -> CryptoDismissal {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/crypto/code/dismissals",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Restore a dismissed code asset
    ///
    /// _Requires permission: `resources:write`._
    ///
    /// DELETE /api/org/{orgId}/crypto/code/dismissals
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    ///
    /// - Parameter assetKey: An asset's `key`, as the asset list returns it.
    public func delete(
        orgId: String? = nil,
        repositoryId: String,
        assetKey: String,
        options: RequestOptions? = nil
    ) async throws {
        try await transport.sendVoid(
            RequestSpec(
                method: "DELETE",
                path: "/api/org/{orgId}/crypto/code/dismissals",
                pathParameters: ["orgId": orgId?.parameterValue],
                query: [QueryParameter("repositoryId", repositoryId), QueryParameter("assetKey", assetKey)]
            ),
            options: options
        )
    }
}

/// `client.crypto.code.repositories`
public final class CryptoCodeRepositoriesNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// List a GitHub repository for scanning
    ///
    /// The installation has to be one the organization connected. The first scan
    /// is asked for at once. Answers 409 for a repository already on the list.
    /// Audit-logged.
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// POST /api/org/{orgId}/crypto/code/repositories
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 409: Conflict
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func create(
        orgId: String? = nil,
        body: CodeCryptoRepositoryCreate,
        options: RequestOptions? = nil
    ) async throws -> CodeCryptoRepository {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/crypto/code/repositories",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Take a repository off the list
    ///
    /// Removes the repository with its scans. Its dismissals are kept by the
    /// repository's name, so they apply again if it is listed again.
    /// Audit-logged.
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// DELETE /api/org/{orgId}/crypto/code/repositories/{repositoryId}
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func delete(
        orgId: String? = nil,
        repositoryId: String,
        options: RequestOptions? = nil
    ) async throws {
        try await transport.sendVoid(
            RequestSpec(
                method: "DELETE",
                path: "/api/org/{orgId}/crypto/code/repositories/{repositoryId}",
                pathParameters: ["orgId": orgId?.parameterValue, "repositoryId": repositoryId.parameterValue]
            ),
            options: options
        )
    }

    /// List scanned GitHub repositories
    ///
    /// The GitHub repositories the organization listed for cryptography scanning,
    /// each with the counts of its newest finished scan and that scan's caps and
    /// skipped files. A scan reads the default branch through the organization's
    /// GitHub App installation with static analysis only; nothing from a
    /// repository is run and no file content is stored.
    ///
    /// _Requires permission: `resources:read`._
    ///
    /// GET /api/org/{orgId}/crypto/code/repositories
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func get(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> CodeCryptoRepositoryList {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto/code/repositories",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Scan a repository now
    ///
    /// Asks for a scan of the default branch's head. The scan is queued, not run
    /// by this request: the scanner starts it within a minute, and the
    /// repository's `runningScan` and `lastScan` say how it went. Answers 409 for
    /// a repository that is off, while a scan is already waiting or running, and
    /// within a minute of its last scan.
    ///
    /// _Requires permission: `resources:write`._
    ///
    /// POST /api/org/{orgId}/crypto/code/repositories/{repositoryId}/scan
    ///
    /// Raises on 404: Not found
    ///
    /// Raises on 409: Conflict
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func scan(
        orgId: String? = nil,
        repositoryId: String,
        options: RequestOptions? = nil
    ) async throws -> CodeCryptoRepository {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/crypto/code/repositories/{repositoryId}/scan",
                pathParameters: ["orgId": orgId?.parameterValue, "repositoryId": repositoryId.parameterValue]
            ),
            options: options
        )
    }

    /// Turn scanning of a repository on or off
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// PUT /api/org/{orgId}/crypto/code/repositories/{repositoryId}
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func update(
        orgId: String? = nil,
        repositoryId: String,
        body: CodeCryptoRepositoryUpdate,
        options: RequestOptions? = nil
    ) async throws -> CodeCryptoRepository {
        return try await transport.send(
            RequestSpec(
                method: "PUT",
                path: "/api/org/{orgId}/crypto/code/repositories/{repositoryId}",
                pathParameters: ["orgId": orgId?.parameterValue, "repositoryId": repositoryId.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }
}

/// `client.crypto.code.settings`
public final class CryptoCodeSettingsNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Get the code scanning settings
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// GET /api/org/{orgId}/crypto/code/settings
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func get(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> CodeCryptoSettings {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto/code/settings",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Update the code scanning settings
    ///
    /// Audit-logged.
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// PUT /api/org/{orgId}/crypto/code/settings
    ///
    /// Raises on 400: Bad request
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func update(
        orgId: String? = nil,
        body: CodeCryptoSettingsUpdate,
        options: RequestOptions? = nil
    ) async throws -> CodeCryptoSettings {
        return try await transport.send(
            RequestSpec(
                method: "PUT",
                path: "/api/org/{orgId}/crypto/code/settings",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }
}

/// `client.crypto.dismissals`
public final class CryptoDismissalsNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Dismiss a cryptography asset
    ///
    /// Accept an asset. It leaves the list and the counts, keeps being computed,
    /// and is reported under `dismissed=true` for as long as it exists.
    /// Idempotent: dismissing an already-dismissed asset rewrites the note and
    /// the author. Audit-logged.
    ///
    /// _Requires permission: `resources:write`._
    ///
    /// POST /api/org/{orgId}/crypto/dismissals
    ///
    /// Raises on 400: Bad request
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func create(
        orgId: String? = nil,
        body: CryptoDismissalCreate,
        options: RequestOptions? = nil
    ) async throws -> CryptoDismissal {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/crypto/dismissals",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Restore a dismissed cryptography asset
    ///
    /// Undo a dismissal, putting the asset back on the list.
    ///
    /// _Requires permission: `resources:write`._
    ///
    /// DELETE /api/org/{orgId}/crypto/dismissals
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    ///
    /// - Parameter assetKey: An asset's `key`, as the asset list returns it.
    public func delete(
        orgId: String? = nil,
        assetKey: String,
        options: RequestOptions? = nil
    ) async throws {
        try await transport.sendVoid(
            RequestSpec(
                method: "DELETE",
                path: "/api/org/{orgId}/crypto/dismissals",
                pathParameters: ["orgId": orgId?.parameterValue],
                query: [QueryParameter("assetKey", assetKey)]
            ),
            options: options
        )
    }
}

/// `client.crypto.endpoints`
public final class CryptoEndpointsNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Add an endpoint to probe
    ///
    /// Add one of the organization's own endpoints by hand. Probes connect only
    /// to public addresses, checked on the address actually connected to, send no
    /// credentials and read nothing past the handshake. An endpoint discovery
    /// already found becomes a manual one. Audit-logged.
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// POST /api/org/{orgId}/crypto/endpoints
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 409: Conflict
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func create(
        orgId: String? = nil,
        body: CryptoEndpointCreate,
        options: RequestOptions? = nil
    ) async throws -> CryptoEndpoint {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/crypto/endpoints",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Remove a manual endpoint
    ///
    /// Remove an endpoint added by hand, with its probes. A discovered endpoint
    /// answers 409: the next discovery would find it again, so turn it off
    /// instead. Audit-logged.
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// DELETE /api/org/{orgId}/crypto/endpoints/{endpointId}
    ///
    /// Raises on 404: Not found
    ///
    /// Raises on 409: Conflict
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func delete(
        orgId: String? = nil,
        endpointId: String,
        options: RequestOptions? = nil
    ) async throws {
        try await transport.sendVoid(
            RequestSpec(
                method: "DELETE",
                path: "/api/org/{orgId}/crypto/endpoints/{endpointId}",
                pathParameters: ["orgId": orgId?.parameterValue, "endpointId": endpointId.parameterValue]
            ),
            options: options
        )
    }

    /// List probed endpoints
    ///
    /// The endpoints probes go to, each with what its latest probe saw. Only the
    /// organization's own: hostnames its synced resources expose, SSH hosts it
    /// already connects to, and endpoints an admin added.
    ///
    /// _Requires permission: `resources:read`._
    ///
    /// GET /api/org/{orgId}/crypto/endpoints
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func get(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> CryptoEndpointList {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto/endpoints",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Probe an endpoint now
    ///
    /// Run the TLS or SSH handshake against one listed endpoint and return it
    /// with what the probe saw. A probe that does not get through is a result
    /// with an `errorClass`, not an error. Answers 409 while probing is off, for
    /// a disabled endpoint, and within a minute of the endpoint's last probe.
    ///
    /// _Requires permission: `resources:write`._
    ///
    /// POST /api/org/{orgId}/crypto/endpoints/{endpointId}/probe
    ///
    /// Raises on 404: Not found
    ///
    /// Raises on 409: Conflict
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func probe(
        orgId: String? = nil,
        endpointId: String,
        options: RequestOptions? = nil
    ) async throws -> CryptoEndpoint {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/crypto/endpoints/{endpointId}/probe",
                pathParameters: ["orgId": orgId?.parameterValue, "endpointId": endpointId.parameterValue]
            ),
            options: options
        )
    }

    /// Edit or turn off an endpoint
    ///
    /// A manual endpoint can be pointed at another host, port or protocol, which
    /// drops what was seen at the old one. A discovered endpoint can only be
    /// turned on or off. Audit-logged.
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// PUT /api/org/{orgId}/crypto/endpoints/{endpointId}
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// Raises on 409: Conflict
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func update(
        orgId: String? = nil,
        endpointId: String,
        body: CryptoEndpointUpdate,
        options: RequestOptions? = nil
    ) async throws -> CryptoEndpoint {
        return try await transport.send(
            RequestSpec(
                method: "PUT",
                path: "/api/org/{orgId}/crypto/endpoints/{endpointId}",
                pathParameters: ["orgId": orgId?.parameterValue, "endpointId": endpointId.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }
}

/// `client.crypto.settings`
public final class CryptoSettingsNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Get the quantum readiness settings
    ///
    /// An organization that never saved reads the shipped defaults: probing on,
    /// newly introduced classical cryptography a `should-fix`.
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// GET /api/org/{orgId}/crypto/settings
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func get(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> CryptoSettings {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/crypto/settings",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Update the quantum readiness settings
    ///
    /// Turning probing off stops scheduled probes and refuses probes asked for by
    /// hand. What earlier probes saw stays in the inventory. Audit-logged.
    ///
    /// _Requires permission: `org:settings:write`._
    ///
    /// PUT /api/org/{orgId}/crypto/settings
    ///
    /// Raises on 400: Bad request
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func update(
        orgId: String? = nil,
        body: CryptoSettingsUpdate,
        options: RequestOptions? = nil
    ) async throws -> CryptoSettings {
        return try await transport.send(
            RequestSpec(
                method: "PUT",
                path: "/api/org/{orgId}/crypto/settings",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }
}
