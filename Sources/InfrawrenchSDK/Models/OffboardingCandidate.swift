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

public struct OffboardingCandidate: Codable, Hashable, Sendable {
    public enum Kind: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case member
        case apiKey
        case sshKey
        case principal
        case seat
        case resource
        case onCall
        case onCallCover
        case lease
        case jitGrant
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "member": self = .member
            case "api-key": self = .apiKey
            case "ssh-key": self = .sshKey
            case "principal": self = .principal
            case "seat": self = .seat
            case "resource": self = .resource
            case "on-call": self = .onCall
            case "on-call-cover": self = .onCallCover
            case "lease": self = .lease
            case "jit-grant": self = .jitGrant
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .member: return "member"
            case .apiKey: return "api-key"
            case .sshKey: return "ssh-key"
            case .principal: return "principal"
            case .seat: return "seat"
            case .resource: return "resource"
            case .onCall: return "on-call"
            case .onCallCover: return "on-call-cover"
            case .lease: return "lease"
            case .jitGrant: return "jit-grant"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Kind] = [
            .member,
            .apiKey,
            .sshKey,
            .principal,
            .seat,
            .resource,
            .onCall,
            .onCallCover,
            .lease,
            .jitGrant,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public enum Confidence: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case exact
        case alias
        case possible
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "exact": self = .exact
            case "alias": self = .alias
            case "possible": self = .possible
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .exact: return "exact"
            case .alias: return "alias"
            case .possible: return "possible"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Confidence] = [
            .exact,
            .alias,
            .possible,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public var key: String
    /// What the row is: their Infrawrench membership, API key or SSH key; a cloud
    /// principal (an IAM user, a membership, a personal key); a paid seat;
    /// another synced resource that names them or that they own; an on-call
    /// rotation or a cover they have not served; a lease they set; a just-in-time
    /// grant they hold.
    public var kind: Kind
    public var title: String
    public var detail: String?
    public var pluginId: String?
    public var providerName: String?
    public var accountId: String?
    public var accountName: String?
    public var resourceId: String?
    public var resourceTypeId: String?
    /// `exact`: their email. `alias`: a handle or address listed on the
    /// offboarding. `possible`: something weaker (the part of the email before
    /// the `@`, the same name at another domain, their full name) that a person
    /// has to confirm before any action is offered.
    public var confidence: Confidence
    public var matchReason: String
    public var actions: [OffboardingActionId]

    public init(
        key: String,
        kind: Kind,
        title: String,
        detail: String? = nil,
        pluginId: String? = nil,
        providerName: String? = nil,
        accountId: String? = nil,
        accountName: String? = nil,
        resourceId: String? = nil,
        resourceTypeId: String? = nil,
        confidence: Confidence,
        matchReason: String,
        actions: [OffboardingActionId]
    ) {
        self.key = key
        self.kind = kind
        self.title = title
        self.detail = detail
        self.pluginId = pluginId
        self.providerName = providerName
        self.accountId = accountId
        self.accountName = accountName
        self.resourceId = resourceId
        self.resourceTypeId = resourceTypeId
        self.confidence = confidence
        self.matchReason = matchReason
        self.actions = actions
    }
}
