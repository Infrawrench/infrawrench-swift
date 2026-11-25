/*
 * InfrawrenchSDK v1.126.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.126.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

/// `client.offboardings`
public final class OffboardingsNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport
    /// `client.offboardings.get`
    public let get: OffboardingsGetNamespace
    /// `client.offboardings.items`
    public let items: OffboardingsItemsNamespace

    init(transport: ApiTransport) {
        self.transport = transport
        self.get = OffboardingsGetNamespace(transport: transport)
        self.items = OffboardingsItemsNamespace(transport: transport)
    }

    /// Start an offboarding
    ///
    /// Start the checklist for someone leaving, by email plus any aliases, and
    /// sweep for everything tied to them: their Infrawrench membership, API keys
    /// and SSH keys; cloud principals and other synced resources that carry their
    /// email or an alias in any field or that the ownership records name them
    /// owner of; paid seats; on-call rotations and covers; leases they set;
    /// just-in-time grants they hold. The sweep reads synced state only and makes
    /// no provider calls.
    ///
    /// Starting again for somebody who already has an open offboarding returns
    /// that one, with any new aliases merged in.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// POST /api/org/{orgId}/offboardings
    ///
    /// Raises on 400: Bad request
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func create(
        orgId: String? = nil,
        body: OffboardingStartInput,
        options: RequestOptions? = nil
    ) async throws -> OffboardingStartResponse {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/offboardings",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Export an offboarding as evidence
    ///
    /// The checklist as a download, one row per item, rejected matches included
    /// and labelled. CSV cells are all quoted and spreadsheet formulas
    /// neutralised. Exports are recorded in the audit log.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// GET /api/org/{orgId}/offboardings/{id}/export
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    ///
    /// - Parameter format: Defaults to "csv". One of `csv`, `json`.
    public func export(
        orgId: String? = nil,
        id: String,
        format: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> Offboarding {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/offboardings/{id}/export",
                pathParameters: ["orgId": orgId?.parameterValue, "id": id.parameterValue],
                query: [QueryParameter("format", format)]
            ),
            options: options
        )
    }

    /// Members who can take something over
    ///
    /// The organization's members, for picking who takes over a resource or an
    /// on-call slot.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// GET /api/org/{orgId}/offboardings/members
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func members(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> OffboardingMembers {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/offboardings/members",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Preview an offboarding sweep
    ///
    /// What starting an offboarding would find for a person, without saving
    /// anything.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// POST /api/org/{orgId}/offboardings/preview
    ///
    /// Raises on 400: Bad request
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func preview(
        orgId: String? = nil,
        body: OffboardingPreviewInput,
        options: RequestOptions? = nil
    ) async throws -> OffboardingPreview {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/offboardings/preview",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Rescan an offboarding
    ///
    /// Sweep again. Rows already dealt with keep their outcome; a row no longer
    /// found is marked `gone`. A closed offboarding is returned unchanged.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// POST /api/org/{orgId}/offboardings/{id}/rescan
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func rescan(
        orgId: String? = nil,
        id: String,
        options: RequestOptions? = nil
    ) async throws -> Offboarding {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/offboardings/{id}/rescan",
                pathParameters: ["orgId": orgId?.parameterValue, "id": id.parameterValue]
            ),
            options: options
        )
    }

    /// Edit an offboarding
    ///
    /// Change the aliases (which rescans), the note, or the status: `completed`
    /// or `canceled` closes the checklist, `open` reopens it.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// PATCH /api/org/{orgId}/offboardings/{id}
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
        id: String,
        body: OffboardingPatchInput,
        options: RequestOptions? = nil
    ) async throws -> Offboarding {
        return try await transport.send(
            RequestSpec(
                method: "PATCH",
                path: "/api/org/{orgId}/offboardings/{id}",
                pathParameters: ["orgId": orgId?.parameterValue, "id": id.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }
}

/// `client.offboardings.get`
public final class OffboardingsGetNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// List offboardings
    ///
    /// Every offboarding checklist, newest first, with progress.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// GET /api/org/{orgId}/offboardings
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func get(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> OffboardingList {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/offboardings",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Get an offboarding
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// GET /api/org/{orgId}/offboardings/{id}
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func getOrgOrgIdOffboardingsId(
        orgId: String? = nil,
        id: String,
        options: RequestOptions? = nil
    ) async throws -> Offboarding {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/offboardings/{id}",
                pathParameters: ["orgId": orgId?.parameterValue, "id": id.parameterValue]
            ),
            options: options
        )
    }
}

/// `client.offboardings.items`
public final class OffboardingsItemsNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Act on a checklist row
    ///
    /// Run one of the row's `actions`. Each needs the permission its own surface
    /// asks for on top of `team:remove` (403 otherwise), and the ones that reach
    /// a provider (`revoke`, `remove`, `remove-seat`, `revoke-jit`) are blocked
    /// by an active change freeze (423). Refused (409) for an unconfirmed or
    /// rejected match, a closed offboarding, or an action the row does not offer.
    /// Every attempt is recorded in the audit log.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// POST /api/org/{orgId}/offboardings/{id}/items/{itemId}/action
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 403: Forbidden
    ///
    /// Raises on 404: Not found
    ///
    /// Raises on 409: Conflict
    ///
    /// Raises on 423: Blocked by an active change freeze. Retry with the
    /// `x-change-freeze-override: true` header if you hold `freezes:override`;
    /// both blocks and overrides are audit-logged.
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func action(
        orgId: String? = nil,
        id: String,
        itemId: String,
        body: OffboardingActionInput,
        options: RequestOptions? = nil
    ) async throws -> OffboardingActionResult {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/offboardings/{id}/items/{itemId}/action",
                pathParameters: ["orgId": orgId?.parameterValue, "id": id.parameterValue, "itemId": itemId.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Confirm a match or mark a row by hand
    ///
    /// Confirm or reject a possible match, mark a row done (handled in the
    /// provider) or skipped (not needed), reopen it, or leave a note.
    ///
    /// _Requires permission: `team:remove`._
    ///
    /// PATCH /api/org/{orgId}/offboardings/{id}/items/{itemId}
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
        id: String,
        itemId: String,
        body: OffboardingItemPatchInput,
        options: RequestOptions? = nil
    ) async throws -> OffboardingItem {
        return try await transport.send(
            RequestSpec(
                method: "PATCH",
                path: "/api/org/{orgId}/offboardings/{id}/items/{itemId}",
                pathParameters: ["orgId": orgId?.parameterValue, "id": id.parameterValue, "itemId": itemId.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }
}
