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

public struct ResourceRunwayRow: Codable, Hashable, Sendable {
    public enum LimitSource: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case provider
        case plan
        case constant
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "provider": self = .provider
            case "plan": self = .plan
            case "constant": self = .constant
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .provider: return "provider"
            case .plan: return "plan"
            case .constant: return "constant"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [LimitSource] = [
            .provider,
            .plan,
            .constant,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public enum Kind: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case runway
        case allowance
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "runway": self = .runway
            case "allowance": self = .allowance
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .runway: return "runway"
            case .allowance: return "allowance"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Kind] = [
            .runway,
            .allowance,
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
        case field
        case output
        case metric
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "field": self = .field
            case "output": self = .output
            case "metric": self = .metric
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .field: return "field"
            case .output: return "output"
            case .metric: return "metric"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Source] = [
            .field,
            .output,
            .metric,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public enum Status: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case full
        case critical
        case watch
        case ok
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "full": self = .full
            case "critical": self = .critical
            case "watch": self = .watch
            case "ok": self = .ok
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .full: return "full"
            case .critical: return "critical"
            case .watch: return "watch"
            case .ok: return "ok"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Status] = [
            .full,
            .critical,
            .watch,
            .ok,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    /// The usage's key within the resource: a field or output key, or
    /// `metric:<series>`.
    public var key: String
    public var resourceId: ResourceId
    public var resourceName: String
    public var resourceTypeId: ResourceTypeId
    public var accountId: String
    public var accountName: String
    public var pluginId: PluginId
    public var label: String
    /// What both numbers count. `bytes` is a byte count; anything else is a word.
    public var unit: String?
    public var used: Double
    public var limit: Double
    /// used / limit, not clamped at 1.
    public var utilization: Double
    /// Whose number the limit is: `provider` (read from the resource itself, so
    /// it follows resizes), `plan` (the provider's published allowance for the
    /// plan in `plan`), or `constant` (a fixed documented ceiling).
    public var limitSource: LimitSource
    public var plan: String?
    /// `allowance` resets every month; `runway` accumulates until it hits the
    /// limit.
    public var kind: Kind
    public var source: Source
    /// When the current reading was taken.
    public var observedAt: String
    public var forecast: RunwayForecast
    public var cycle: RunwayCycle?
    /// Where the usage sits: `full` (used >= limit now), `critical` (alerting:
    /// reaches the limit within the organization's runway days on a clean trend,
    /// or a monthly allowance is past the allowance threshold or projected past
    /// its limit before the cycle resets), `watch` (inside the runway days but
    /// the trend is too noisy to alert on), or `ok`.
    public var status: Status
    /// The readings the projection used: the trend window for a runway row, the
    /// current cycle for an allowance.
    public var history: [RunwayPoint]

    public init(
        key: String,
        resourceId: ResourceId,
        resourceName: String,
        resourceTypeId: ResourceTypeId,
        accountId: String,
        accountName: String,
        pluginId: PluginId,
        label: String,
        unit: String? = nil,
        used: Double,
        limit: Double,
        utilization: Double,
        limitSource: LimitSource,
        plan: String? = nil,
        kind: Kind,
        source: Source,
        observedAt: String,
        forecast: RunwayForecast,
        cycle: RunwayCycle? = nil,
        status: Status,
        history: [RunwayPoint]
    ) {
        self.key = key
        self.resourceId = resourceId
        self.resourceName = resourceName
        self.resourceTypeId = resourceTypeId
        self.accountId = accountId
        self.accountName = accountName
        self.pluginId = pluginId
        self.label = label
        self.unit = unit
        self.used = used
        self.limit = limit
        self.utilization = utilization
        self.limitSource = limitSource
        self.plan = plan
        self.kind = kind
        self.source = source
        self.observedAt = observedAt
        self.forecast = forecast
        self.cycle = cycle
        self.status = status
        self.history = history
    }
}
