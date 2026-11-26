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

/// A permission string. Roles may grant exact permissions like the entries in
/// this enum, or wildcards (e.g. `resources:*:read`, `*`).
public enum Permission: RawRepresentable, Codable, Hashable, Sendable, ParameterValue {
    case accountsRead
    case accountsWrite
    case accountsDelete
    case resourcesRead
    case resourcesWrite
    case resourcesDelete
    case resourcesExecute
    case secretsRead
    case secretsWrite
    case storageRead
    case storageWrite
    case dashboardsRead
    case dashboardsWrite
    case workflowsRead
    case workflowsWrite
    case workflowsApprove
    case deploymentsRead
    case deploymentsWrite
    case costsRead
    case costsWrite
    case budgetsRead
    case budgetsWrite
    case metricAlertsRead
    case metricAlertsWrite
    case freezesRead
    case freezesWrite
    case freezesOverride
    case ciRead
    case ciWrite
    case ciApprove
    case ciAccessWrite
    case gitRead
    case gitWrite
    case gitAdmin
    case incidentsRead
    case incidentsWrite
    case tagPolicyOverride
    case configRead
    case configWrite
    case iacRead
    case iacWrite
    case auditRead
    case accessRead
    case accessRequest
    case accessApprove
    case teamRead
    case teamInvite
    case teamRoleWrite
    case teamRemove
    case apikeysRead
    case apikeysWrite
    case billingRead
    case billingWrite
    case sshKeysRead
    case sshKeysWrite
    case sessionRecordingsRead
    case sessionRecordingsWrite
    case bastionsRead
    case bastionsWrite
    case chatRead
    case chatWrite
    case jiraRead
    case jiraWrite
    case linearRead
    case linearWrite
    case githubIssuesRead
    case githubIssuesWrite
    case invoicesRead
    case invoicesWrite
    case invoicesIssue
    case pagesWrite
    case sharingOverride
    case orgAppsWrite
    case orgSettingsWrite
    /// A value the API added after this SDK was generated. Kept rather than
    /// rejected, so a new server-side value cannot break decoding.
    case unrecognized(String)

    public init(rawValue: String) {
        switch rawValue {
        case "accounts:read": self = .accountsRead
        case "accounts:write": self = .accountsWrite
        case "accounts:delete": self = .accountsDelete
        case "resources:read": self = .resourcesRead
        case "resources:write": self = .resourcesWrite
        case "resources:delete": self = .resourcesDelete
        case "resources:execute": self = .resourcesExecute
        case "secrets:read": self = .secretsRead
        case "secrets:write": self = .secretsWrite
        case "storage:read": self = .storageRead
        case "storage:write": self = .storageWrite
        case "dashboards:read": self = .dashboardsRead
        case "dashboards:write": self = .dashboardsWrite
        case "workflows:read": self = .workflowsRead
        case "workflows:write": self = .workflowsWrite
        case "workflows:approve": self = .workflowsApprove
        case "deployments:read": self = .deploymentsRead
        case "deployments:write": self = .deploymentsWrite
        case "costs:read": self = .costsRead
        case "costs:write": self = .costsWrite
        case "budgets:read": self = .budgetsRead
        case "budgets:write": self = .budgetsWrite
        case "metric-alerts:read": self = .metricAlertsRead
        case "metric-alerts:write": self = .metricAlertsWrite
        case "freezes:read": self = .freezesRead
        case "freezes:write": self = .freezesWrite
        case "freezes:override": self = .freezesOverride
        case "ci:read": self = .ciRead
        case "ci:write": self = .ciWrite
        case "ci:approve": self = .ciApprove
        case "ci-access:write": self = .ciAccessWrite
        case "git:read": self = .gitRead
        case "git:write": self = .gitWrite
        case "git:admin": self = .gitAdmin
        case "incidents:read": self = .incidentsRead
        case "incidents:write": self = .incidentsWrite
        case "tag-policy:override": self = .tagPolicyOverride
        case "config:read": self = .configRead
        case "config:write": self = .configWrite
        case "iac:read": self = .iacRead
        case "iac:write": self = .iacWrite
        case "audit:read": self = .auditRead
        case "access:read": self = .accessRead
        case "access:request": self = .accessRequest
        case "access:approve": self = .accessApprove
        case "team:read": self = .teamRead
        case "team:invite": self = .teamInvite
        case "team:role:write": self = .teamRoleWrite
        case "team:remove": self = .teamRemove
        case "apikeys:read": self = .apikeysRead
        case "apikeys:write": self = .apikeysWrite
        case "billing:read": self = .billingRead
        case "billing:write": self = .billingWrite
        case "ssh-keys:read": self = .sshKeysRead
        case "ssh-keys:write": self = .sshKeysWrite
        case "session-recordings:read": self = .sessionRecordingsRead
        case "session-recordings:write": self = .sessionRecordingsWrite
        case "bastions:read": self = .bastionsRead
        case "bastions:write": self = .bastionsWrite
        case "chat:read": self = .chatRead
        case "chat:write": self = .chatWrite
        case "jira:read": self = .jiraRead
        case "jira:write": self = .jiraWrite
        case "linear:read": self = .linearRead
        case "linear:write": self = .linearWrite
        case "github-issues:read": self = .githubIssuesRead
        case "github-issues:write": self = .githubIssuesWrite
        case "invoices:read": self = .invoicesRead
        case "invoices:write": self = .invoicesWrite
        case "invoices:issue": self = .invoicesIssue
        case "pages:write": self = .pagesWrite
        case "sharing:override": self = .sharingOverride
        case "org:apps:write": self = .orgAppsWrite
        case "org:settings:write": self = .orgSettingsWrite
        default: self = .unrecognized(rawValue)
        }
    }

    public var rawValue: String {
        switch self {
        case .accountsRead: return "accounts:read"
        case .accountsWrite: return "accounts:write"
        case .accountsDelete: return "accounts:delete"
        case .resourcesRead: return "resources:read"
        case .resourcesWrite: return "resources:write"
        case .resourcesDelete: return "resources:delete"
        case .resourcesExecute: return "resources:execute"
        case .secretsRead: return "secrets:read"
        case .secretsWrite: return "secrets:write"
        case .storageRead: return "storage:read"
        case .storageWrite: return "storage:write"
        case .dashboardsRead: return "dashboards:read"
        case .dashboardsWrite: return "dashboards:write"
        case .workflowsRead: return "workflows:read"
        case .workflowsWrite: return "workflows:write"
        case .workflowsApprove: return "workflows:approve"
        case .deploymentsRead: return "deployments:read"
        case .deploymentsWrite: return "deployments:write"
        case .costsRead: return "costs:read"
        case .costsWrite: return "costs:write"
        case .budgetsRead: return "budgets:read"
        case .budgetsWrite: return "budgets:write"
        case .metricAlertsRead: return "metric-alerts:read"
        case .metricAlertsWrite: return "metric-alerts:write"
        case .freezesRead: return "freezes:read"
        case .freezesWrite: return "freezes:write"
        case .freezesOverride: return "freezes:override"
        case .ciRead: return "ci:read"
        case .ciWrite: return "ci:write"
        case .ciApprove: return "ci:approve"
        case .ciAccessWrite: return "ci-access:write"
        case .gitRead: return "git:read"
        case .gitWrite: return "git:write"
        case .gitAdmin: return "git:admin"
        case .incidentsRead: return "incidents:read"
        case .incidentsWrite: return "incidents:write"
        case .tagPolicyOverride: return "tag-policy:override"
        case .configRead: return "config:read"
        case .configWrite: return "config:write"
        case .iacRead: return "iac:read"
        case .iacWrite: return "iac:write"
        case .auditRead: return "audit:read"
        case .accessRead: return "access:read"
        case .accessRequest: return "access:request"
        case .accessApprove: return "access:approve"
        case .teamRead: return "team:read"
        case .teamInvite: return "team:invite"
        case .teamRoleWrite: return "team:role:write"
        case .teamRemove: return "team:remove"
        case .apikeysRead: return "apikeys:read"
        case .apikeysWrite: return "apikeys:write"
        case .billingRead: return "billing:read"
        case .billingWrite: return "billing:write"
        case .sshKeysRead: return "ssh-keys:read"
        case .sshKeysWrite: return "ssh-keys:write"
        case .sessionRecordingsRead: return "session-recordings:read"
        case .sessionRecordingsWrite: return "session-recordings:write"
        case .bastionsRead: return "bastions:read"
        case .bastionsWrite: return "bastions:write"
        case .chatRead: return "chat:read"
        case .chatWrite: return "chat:write"
        case .jiraRead: return "jira:read"
        case .jiraWrite: return "jira:write"
        case .linearRead: return "linear:read"
        case .linearWrite: return "linear:write"
        case .githubIssuesRead: return "github-issues:read"
        case .githubIssuesWrite: return "github-issues:write"
        case .invoicesRead: return "invoices:read"
        case .invoicesWrite: return "invoices:write"
        case .invoicesIssue: return "invoices:issue"
        case .pagesWrite: return "pages:write"
        case .sharingOverride: return "sharing:override"
        case .orgAppsWrite: return "org:apps:write"
        case .orgSettingsWrite: return "org:settings:write"
        case .unrecognized(let value): return value
        }
    }

    /// Every value the spec declares. `unrecognized` is deliberately absent.
    public static let allKnownCases: [Permission] = [
        .accountsRead,
        .accountsWrite,
        .accountsDelete,
        .resourcesRead,
        .resourcesWrite,
        .resourcesDelete,
        .resourcesExecute,
        .secretsRead,
        .secretsWrite,
        .storageRead,
        .storageWrite,
        .dashboardsRead,
        .dashboardsWrite,
        .workflowsRead,
        .workflowsWrite,
        .workflowsApprove,
        .deploymentsRead,
        .deploymentsWrite,
        .costsRead,
        .costsWrite,
        .budgetsRead,
        .budgetsWrite,
        .metricAlertsRead,
        .metricAlertsWrite,
        .freezesRead,
        .freezesWrite,
        .freezesOverride,
        .ciRead,
        .ciWrite,
        .ciApprove,
        .ciAccessWrite,
        .gitRead,
        .gitWrite,
        .gitAdmin,
        .incidentsRead,
        .incidentsWrite,
        .tagPolicyOverride,
        .configRead,
        .configWrite,
        .iacRead,
        .iacWrite,
        .auditRead,
        .accessRead,
        .accessRequest,
        .accessApprove,
        .teamRead,
        .teamInvite,
        .teamRoleWrite,
        .teamRemove,
        .apikeysRead,
        .apikeysWrite,
        .billingRead,
        .billingWrite,
        .sshKeysRead,
        .sshKeysWrite,
        .sessionRecordingsRead,
        .sessionRecordingsWrite,
        .bastionsRead,
        .bastionsWrite,
        .chatRead,
        .chatWrite,
        .jiraRead,
        .jiraWrite,
        .linearRead,
        .linearWrite,
        .githubIssuesRead,
        .githubIssuesWrite,
        .invoicesRead,
        .invoicesWrite,
        .invoicesIssue,
        .pagesWrite,
        .sharingOverride,
        .orgAppsWrite,
        .orgSettingsWrite,
    ]

    public init(from decoder: any Decoder) throws {
        self.init(rawValue: try decoder.singleValueContainer().decode(String.self))
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}
