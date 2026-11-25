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

public struct RunwayForecast: Codable, Hashable, Sendable {
    public enum Method: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case trend
        case cycleAverage
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "trend": self = .trend
            case "cycle-average": self = .cycleAverage
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .trend: return "trend"
            case .cycleAverage: return "cycle-average"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Method] = [
            .trend,
            .cycleAverage,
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
        case ok
        case noisy
        case short
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "ok": self = .ok
            case "noisy": self = .noisy
            case "short": self = .short
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .ok: return "ok"
            case .noisy: return "noisy"
            case .short: return "short"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Confidence] = [
            .ok,
            .noisy,
            .short,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    /// Change in usage per day, in the row's unit. A Theil-Sen slope (the median
    /// of every pairwise slope) over the recorded readings, or for a monthly
    /// allowance with too few readings this cycle, the average since the cycle
    /// started. Null without a rate.
    public var perDay: Double?
    /// Days until usage reaches the limit at that rate. Null when flat or
    /// falling, when already full, when the crossing is more than 365 days out,
    /// or (for an allowance) when the cycle resets first.
    public var daysLeft: Double?
    /// The crossing, when `daysLeft` is set.
    public var fullAt: String?
    public var method: Method?
    /// `short`: fewer than 3 readings or less than a day of history, so no
    /// projection. `noisy`: the scatter around the trend is as large as the
    /// change it explains. `ok` otherwise.
    public var confidence: Confidence
    /// Readings the fit used.
    public var points: Int

    public init(
        perDay: Double? = nil,
        daysLeft: Double? = nil,
        fullAt: String? = nil,
        method: Method? = nil,
        confidence: Confidence,
        points: Int
    ) {
        self.perDay = perDay
        self.daysLeft = daysLeft
        self.fullAt = fullAt
        self.method = method
        self.confidence = confidence
        self.points = points
    }
}
