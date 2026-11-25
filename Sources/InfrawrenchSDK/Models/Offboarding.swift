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

public struct Offboarding: Codable, Hashable, Sendable {
    public enum Status: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case open
        case completed
        case canceled
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "open": self = .open
            case "completed": self = .completed
            case "canceled": self = .canceled
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .open: return "open"
            case .completed: return "completed"
            case .canceled: return "canceled"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Status] = [
            .open,
            .completed,
            .canceled,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public enum Source: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case manual
        case directory
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "manual": self = .manual
            case "directory": self = .directory
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .manual: return "manual"
            case .directory: return "directory"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Source] = [
            .manual,
            .directory,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public var id: String
    /// Lower-cased.
    public var email: String
    public var name: String?
    /// Their Infrawrench user id, when they had an account.
    public var userId: String?
    /// Handles and other addresses providers know them by, normalized.
    public var aliases: [String]
    /// `open` while the checklist is being worked through; `completed` and
    /// `canceled` freeze it as evidence (a rescan no longer changes it).
    public var status: Status
    /// `manual` when somebody started it; `directory` when an identity directory
    /// reported the person deprovisioned.
    public var source: Source
    public var sourceDetail: String?
    public var startedByName: String?
    public var note: String?
    public var createdAt: String
    public var updatedAt: String
    public var completedAt: String?
    public var lastScannedAt: String?
    /// The last scan matched more synced resources than one scan reads, so some
    /// may be missing.
    public var scanTruncated: Bool
    public var progress: OffboardingProgress
    public var items: [OffboardingItem]

    public init(
        id: String,
        email: String,
        name: String? = nil,
        userId: String? = nil,
        aliases: [String],
        status: Status,
        source: Source,
        sourceDetail: String? = nil,
        startedByName: String? = nil,
        note: String? = nil,
        createdAt: String,
        updatedAt: String,
        completedAt: String? = nil,
        lastScannedAt: String? = nil,
        scanTruncated: Bool,
        progress: OffboardingProgress,
        items: [OffboardingItem]
    ) {
        self.id = id
        self.email = email
        self.name = name
        self.userId = userId
        self.aliases = aliases
        self.status = status
        self.source = source
        self.sourceDetail = sourceDetail
        self.startedByName = startedByName
        self.note = note
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.completedAt = completedAt
        self.lastScannedAt = lastScannedAt
        self.scanTruncated = scanTruncated
        self.progress = progress
        self.items = items
    }
}
