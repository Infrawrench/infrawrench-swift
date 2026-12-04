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

/// `revoke` runs the plugin's declared revoke action
/// (`principalRole.revokeActionId`); `remove` deletes a principal whose plugin
/// declares `offboardByDelete` (a membership, a personal token); `remove-seat`
/// removes a paid seat through the provider; `transfer-ownership` and
/// `reassign-on-call` need a `targetUserId`.
public enum OffboardingActionId: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
    case revoke
    case remove
    case removeSeat
    case removeMember
    case revokeApiKey
    case deleteSshKey
    case transferOwnership
    case reassignOnCall
    case removeFromRotation
    case cancelCover
    case cancelLease
    case revokeJit
    /// A value the API added after this SDK was generated. Kept rather than
    /// rejected, so a new server-side value cannot break decoding.
    case unrecognized(String)

    public init(rawValue: String) {
        switch rawValue {
        case "revoke": self = .revoke
        case "remove": self = .remove
        case "remove-seat": self = .removeSeat
        case "remove-member": self = .removeMember
        case "revoke-api-key": self = .revokeApiKey
        case "delete-ssh-key": self = .deleteSshKey
        case "transfer-ownership": self = .transferOwnership
        case "reassign-on-call": self = .reassignOnCall
        case "remove-from-rotation": self = .removeFromRotation
        case "cancel-cover": self = .cancelCover
        case "cancel-lease": self = .cancelLease
        case "revoke-jit": self = .revokeJit
        default: self = .unrecognized(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .revoke: return "revoke"
        case .remove: return "remove"
        case .removeSeat: return "remove-seat"
        case .removeMember: return "remove-member"
        case .revokeApiKey: return "revoke-api-key"
        case .deleteSshKey: return "delete-ssh-key"
        case .transferOwnership: return "transfer-ownership"
        case .reassignOnCall: return "reassign-on-call"
        case .removeFromRotation: return "remove-from-rotation"
        case .cancelCover: return "cancel-cover"
        case .cancelLease: return "cancel-lease"
        case .revokeJit: return "revoke-jit"
        case .unrecognized(let value): return value
        }
    }

    /// Every value the spec declares. `unrecognized` is deliberately absent.
    public static let allKnownCases: [OffboardingActionId] = [
        .revoke,
        .remove,
        .removeSeat,
        .removeMember,
        .revokeApiKey,
        .deleteSshKey,
        .transferOwnership,
        .reassignOnCall,
        .removeFromRotation,
        .cancelCover,
        .cancelLease,
        .revokeJit,
    ]

    public init(from decoder: any Decoder) throws {
        self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}
