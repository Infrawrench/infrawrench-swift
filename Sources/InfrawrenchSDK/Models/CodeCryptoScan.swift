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

public struct CodeCryptoScan: Codable, Hashable, Sendable {
    public enum Status: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case running
        case done
        case failed
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "running": self = .running
            case "done": self = .done
            case "failed": self = .failed
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .running: return "running"
            case .done: return "done"
            case .failed: return "failed"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Status] = [
            .running,
            .done,
            .failed,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public enum Trigger: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case push
        case manual
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "push": self = .push
            case "manual": self = .manual
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .push: return "push"
            case .manual: return "manual"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Trigger] = [
            .push,
            .manual,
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
    /// The commit that was scanned.
    public var commitSha: String
    public var branch: String
    /// The scanner's version. A repository is scanned again when it changes.
    public var scannerVersion: String
    public var status: Status
    /// `push`: the default branch moved or the scanner changed. `manual`:
    /// somebody asked.
    public var trigger: Trigger
    public var filesScanned: Int
    public var assetsCount: Int
    /// The caps the scan ran into, so a capped scan never reads as a complete
    /// one: `file-count`, `file-size`, `total-bytes`, `assets-per-file`, `tree`
    /// (GitHub truncated the tree listing) and `assets` (more were found than a
    /// scan keeps). Empty when the scan read everything.
    public var capsHit: [String]
    /// Every file left out, by reason: `unsupported`, `excluded-directory`,
    /// `lockfile`, `too-large`, `binary`, `generated`, `asset-cap`, `file-cap`,
    /// `total-bytes-cap`, `unread`.
    public var skippedCounts: [String: Int]
    public var error: String?
    public var startedAt: String
    public var finishedAt: String?

    public init(
        id: String,
        commitSha: String,
        branch: String,
        scannerVersion: String,
        status: Status,
        trigger: Trigger,
        filesScanned: Int,
        assetsCount: Int,
        capsHit: [String],
        skippedCounts: [String: Int],
        error: String? = nil,
        startedAt: String,
        finishedAt: String? = nil
    ) {
        self.id = id
        self.commitSha = commitSha
        self.branch = branch
        self.scannerVersion = scannerVersion
        self.status = status
        self.trigger = trigger
        self.filesScanned = filesScanned
        self.assetsCount = assetsCount
        self.capsHit = capsHit
        self.skippedCounts = skippedCounts
        self.error = error
        self.startedAt = startedAt
        self.finishedAt = finishedAt
    }
}
