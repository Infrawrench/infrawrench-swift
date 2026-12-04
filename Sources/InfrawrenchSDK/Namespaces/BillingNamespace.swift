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

/// `client.billing`
public final class BillingNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport
    /// `client.billing.capacity`
    public let capacity: BillingCapacityNamespace
    /// `client.billing.openSource`
    public let openSource: BillingOpenSourceNamespace

    init(transport: ApiTransport) {
        self.transport = transport
        self.capacity = BillingCapacityNamespace(transport: transport)
        self.openSource = BillingOpenSourceNamespace(transport: transport)
    }

    /// Start a Stripe Checkout session
    ///
    /// Rejected with 400 for complimentary organizations; they are never billed.
    ///
    /// _Requires permission: `billing:write`._
    ///
    /// POST /api/org/{orgId}/billing/checkout
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 500: Server error
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func checkout(
        orgId: String? = nil,
        body: SubscriptionCheckoutRequest? = nil,
        options: RequestOptions? = nil
    ) async throws -> StripeRedirectUrl {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/billing/checkout",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: body.map { AnyEncodable($0) }
            ),
            options: options
        )
    }

    /// Update consent on unpaid checkouts for this visitor
    ///
    /// Rewrites the saved analytics consent on this user's Checkout Sessions that
    /// are not yet paid. A withdrawal reaches all of them; any other answer
    /// reaches the matching visitor's sessions and any still pending with no
    /// visitor id. A paid session is left as it was queued.
    ///
    /// _Requires permission: `billing:write`._
    ///
    /// POST /api/org/{orgId}/billing/measurement-consent
    ///
    /// Raises on 403: Forbidden
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func measurementConsent(
        orgId: String? = nil,
        body: SubscriptionCheckoutRequest,
        options: RequestOptions? = nil
    ) async throws -> RevnuConsentRefresh {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/billing/measurement-consent",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }

    /// Get a Stripe customer portal URL
    ///
    /// _Requires permission: `billing:write`._
    ///
    /// POST /api/org/{orgId}/billing/portal
    ///
    /// Raises on 404: Not found
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func portal(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> StripeRedirectUrl {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/billing/portal",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Get the org's billing status (complimentary flag + subscription or `null`)
    ///
    /// _Requires permission: `billing:read`._
    ///
    /// GET /api/org/{orgId}/billing/status
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func status(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> BillingStatus {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/billing/status",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }
}

/// `client.billing.capacity`
public final class BillingCapacityNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Start a Stripe Checkout session for prepaid capacity slots
    ///
    /// A capacity slot is one seat bought outright for a fixed term instead of
    /// rented monthly, and it grants paid-plan access on its own. This is a
    /// one-time payment, so the seats are granted by the
    /// `checkout.session.completed` webhook once Stripe confirms the payment; a
    /// 200 here only means the buyer was sent to a payment page. Rejected with
    /// 400 for complimentary organizations, and 503 when the deployment has no
    /// one-time capacity price configured.
    ///
    /// _Requires permission: `billing:write`._
    ///
    /// POST /api/org/{orgId}/billing/capacity/checkout
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 500: Server error
    ///
    /// Raises on 503: A backing service this endpoint depends on is not available
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func checkout(
        orgId: String? = nil,
        body: CapacityCheckoutRequest? = nil,
        options: RequestOptions? = nil
    ) async throws -> StripeRedirectUrl {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/billing/capacity/checkout",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: body.map { AnyEncodable($0) }
            ),
            options: options
        )
    }
}

/// `client.billing.openSource`
public final class BillingOpenSourceNamespace: Sendable {
    /// Shared request plumbing.
    let transport: ApiTransport

    init(transport: ApiTransport) {
        self.transport = transport
    }

    /// Get the organization's open source plan and what qualifies
    ///
    /// _Requires permission: `billing:read`._
    ///
    /// GET /api/org/{orgId}/billing/open-source
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func get(
        orgId: String? = nil,
        options: RequestOptions? = nil
    ) async throws -> OpenSourceStatus {
        return try await transport.send(
            RequestSpec(
                method: "GET",
                path: "/api/org/{orgId}/billing/open-source",
                pathParameters: ["orgId": orgId?.parameterValue]
            ),
            options: options
        )
    }

    /// Verify a GitHub organization for the open source plan
    ///
    /// Checks the GitHub organisation behind one of this organisation's GitHub
    /// App installations (installing the app on an organisation takes one of its
    /// owners, which is the proof of control) and grants a complimentary plan
    /// when one of its public repositories qualifies. A 200 with `granted: false`
    /// lists what each repository missed. 404 when the installation is not one
    /// this organisation connected, 400 when it is on a personal account or no
    /// longer installed, 409 when the GitHub organisation already backs another
    /// organisation's plan, 503 when GitHub cannot be asked or no GitHub App is
    /// configured.
    ///
    /// _Requires permission: `billing:write`._
    ///
    /// POST /api/org/{orgId}/billing/open-source/verify
    ///
    /// Raises on 400: Bad request
    ///
    /// Raises on 404: Not found
    ///
    /// Raises on 409: Conflict
    ///
    /// Raises on 503: A backing service this endpoint depends on is not available
    ///
    /// - Parameter orgId: Organization id. Defaults to the `orgId` the client was
    /// created with.
    public func verify(
        orgId: String? = nil,
        body: OpenSourceVerifyRequest,
        options: RequestOptions? = nil
    ) async throws -> OpenSourceVerification {
        return try await transport.send(
            RequestSpec(
                method: "POST",
                path: "/api/org/{orgId}/billing/open-source/verify",
                pathParameters: ["orgId": orgId?.parameterValue],
                body: AnyEncodable(body)
            ),
            options: options
        )
    }
}
