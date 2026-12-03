/*
 * InfrawrenchSDK v1.138.0 | MIT | Copyright (c) 2026 Infrawrench Services, Inc.
 * https://github.com/Infrawrench/Infrawrench
 *
 * Generated from the Infrawrench API OpenAPI 3.1 spec (API version 1.138.0).
 *
 * DO NOT EDIT. Regenerate with:
 *   pnpm --filter @infrawrench/web generate:sdk
 *
 * Internal routes are absent by construction: the generator consumes the same
 * published spec that /openapi.json serves, which drops every operation
 * marked x-internal.
 */
import Foundation

public struct TabTarget: Codable, Hashable, Sendable {
    public enum Kind: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case dashboard
        case account
        case resource
        case agents
        case costs
        case savings
        case costReports
        case resourceReports
        case costCanvases
        case k8sEfficiency
        case invoices
        case graph
        case logs
        case changes
        case expiring
        case posture
        case crypto
        case vulnerabilities
        case compliance
        case accessReview
        case jitAccess
        case offboarding
        case backups
        case home
        case wallboard
        case calendar
        case runbooks
        case queryMonitors
        case dns
        case iac
        case environmentDiff
        case environments
        case envFiles
        case sshFanout
        case metricAlerts
        case probes
        case heartbeats
        case statusPages
        case quotas
        case priceCatalog
        case migrationEstimates
        case incidents
        case slos
        case services
        case delivery
        case ci
        case workflows
        case settings
        case chat
        case linuxApp
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "dashboard": self = .dashboard
            case "account": self = .account
            case "resource": self = .resource
            case "agents": self = .agents
            case "costs": self = .costs
            case "savings": self = .savings
            case "cost-reports": self = .costReports
            case "resource-reports": self = .resourceReports
            case "cost-canvases": self = .costCanvases
            case "k8s-efficiency": self = .k8sEfficiency
            case "invoices": self = .invoices
            case "graph": self = .graph
            case "logs": self = .logs
            case "changes": self = .changes
            case "expiring": self = .expiring
            case "posture": self = .posture
            case "crypto": self = .crypto
            case "vulnerabilities": self = .vulnerabilities
            case "compliance": self = .compliance
            case "access-review": self = .accessReview
            case "jit-access": self = .jitAccess
            case "offboarding": self = .offboarding
            case "backups": self = .backups
            case "home": self = .home
            case "wallboard": self = .wallboard
            case "calendar": self = .calendar
            case "runbooks": self = .runbooks
            case "query-monitors": self = .queryMonitors
            case "dns": self = .dns
            case "iac": self = .iac
            case "environment-diff": self = .environmentDiff
            case "environments": self = .environments
            case "env-files": self = .envFiles
            case "ssh-fanout": self = .sshFanout
            case "metric-alerts": self = .metricAlerts
            case "probes": self = .probes
            case "heartbeats": self = .heartbeats
            case "status-pages": self = .statusPages
            case "quotas": self = .quotas
            case "price-catalog": self = .priceCatalog
            case "migration-estimates": self = .migrationEstimates
            case "incidents": self = .incidents
            case "slos": self = .slos
            case "services": self = .services
            case "delivery": self = .delivery
            case "ci": self = .ci
            case "workflows": self = .workflows
            case "settings": self = .settings
            case "chat": self = .chat
            case "linux-app": self = .linuxApp
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .dashboard: return "dashboard"
            case .account: return "account"
            case .resource: return "resource"
            case .agents: return "agents"
            case .costs: return "costs"
            case .savings: return "savings"
            case .costReports: return "cost-reports"
            case .resourceReports: return "resource-reports"
            case .costCanvases: return "cost-canvases"
            case .k8sEfficiency: return "k8s-efficiency"
            case .invoices: return "invoices"
            case .graph: return "graph"
            case .logs: return "logs"
            case .changes: return "changes"
            case .expiring: return "expiring"
            case .posture: return "posture"
            case .crypto: return "crypto"
            case .vulnerabilities: return "vulnerabilities"
            case .compliance: return "compliance"
            case .accessReview: return "access-review"
            case .jitAccess: return "jit-access"
            case .offboarding: return "offboarding"
            case .backups: return "backups"
            case .home: return "home"
            case .wallboard: return "wallboard"
            case .calendar: return "calendar"
            case .runbooks: return "runbooks"
            case .queryMonitors: return "query-monitors"
            case .dns: return "dns"
            case .iac: return "iac"
            case .environmentDiff: return "environment-diff"
            case .environments: return "environments"
            case .envFiles: return "env-files"
            case .sshFanout: return "ssh-fanout"
            case .metricAlerts: return "metric-alerts"
            case .probes: return "probes"
            case .heartbeats: return "heartbeats"
            case .statusPages: return "status-pages"
            case .quotas: return "quotas"
            case .priceCatalog: return "price-catalog"
            case .migrationEstimates: return "migration-estimates"
            case .incidents: return "incidents"
            case .slos: return "slos"
            case .services: return "services"
            case .delivery: return "delivery"
            case .ci: return "ci"
            case .workflows: return "workflows"
            case .settings: return "settings"
            case .chat: return "chat"
            case .linuxApp: return "linux-app"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [Kind] = [
            .dashboard,
            .account,
            .resource,
            .agents,
            .costs,
            .savings,
            .costReports,
            .resourceReports,
            .costCanvases,
            .k8sEfficiency,
            .invoices,
            .graph,
            .logs,
            .changes,
            .expiring,
            .posture,
            .crypto,
            .vulnerabilities,
            .compliance,
            .accessReview,
            .jitAccess,
            .offboarding,
            .backups,
            .home,
            .wallboard,
            .calendar,
            .runbooks,
            .queryMonitors,
            .dns,
            .iac,
            .environmentDiff,
            .environments,
            .envFiles,
            .sshFanout,
            .metricAlerts,
            .probes,
            .heartbeats,
            .statusPages,
            .quotas,
            .priceCatalog,
            .migrationEstimates,
            .incidents,
            .slos,
            .services,
            .delivery,
            .ci,
            .workflows,
            .settings,
            .chat,
            .linuxApp,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public enum View: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
        case details
        case ssh
        case sftp
        case apps
        case scorecards
        /// A value the API added after this SDK was generated. Kept rather than
        /// rejected, so a new server-side value cannot break decoding.
        case unrecognized(String)

        public init(rawValue: String) {
            switch rawValue {
            case "details": self = .details
            case "ssh": self = .ssh
            case "sftp": self = .sftp
            case "apps": self = .apps
            case "scorecards": self = .scorecards
            default: self = .unrecognized(rawValue)
            }
        }

        public var rawValue: String {
            switch self {
            case .details: return "details"
            case .ssh: return "ssh"
            case .sftp: return "sftp"
            case .apps: return "apps"
            case .scorecards: return "scorecards"
            case .unrecognized(let value): return value
            }
        }

        /// Every value the spec declares. `unrecognized` is deliberately absent.
        public static let allKnownCases: [View] = [
            .details,
            .ssh,
            .sftp,
            .apps,
            .scorecards,
        ]

        public init(from decoder: any Decoder) throws {
            self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(rawValue)
        }
    }

    public var kind: Kind
    public var dashboardId: String?
    public var accountId: String?
    public var resourceId: ResourceId?
    public var conversationId: String?
    public var reportId: String?
    public var invoiceId: String?
    public var canvasId: String?
    public var estimateId: String?
    public var sloId: String?
    public var offboardingId: String?
    public var runId: String?
    public var serviceId: String?
    public var view: View?
    public var framework: String?
    public var productId: String?
    public var sessionId: String?
    public var windowId: Int?
    public var appId: String?

    public init(
        kind: Kind,
        dashboardId: String? = nil,
        accountId: String? = nil,
        resourceId: ResourceId? = nil,
        conversationId: String? = nil,
        reportId: String? = nil,
        invoiceId: String? = nil,
        canvasId: String? = nil,
        estimateId: String? = nil,
        sloId: String? = nil,
        offboardingId: String? = nil,
        runId: String? = nil,
        serviceId: String? = nil,
        view: View? = nil,
        framework: String? = nil,
        productId: String? = nil,
        sessionId: String? = nil,
        windowId: Int? = nil,
        appId: String? = nil
    ) {
        self.kind = kind
        self.dashboardId = dashboardId
        self.accountId = accountId
        self.resourceId = resourceId
        self.conversationId = conversationId
        self.reportId = reportId
        self.invoiceId = invoiceId
        self.canvasId = canvasId
        self.estimateId = estimateId
        self.sloId = sloId
        self.offboardingId = offboardingId
        self.runId = runId
        self.serviceId = serviceId
        self.view = view
        self.framework = framework
        self.productId = productId
        self.sessionId = sessionId
        self.windowId = windowId
        self.appId = appId
    }
}
