import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnvelopePurgeConfiguration: EnvelopePurgeConfiguration.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopePurgeConfiguration
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopePurgeConfiguration
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "settings/envelope_purge_configuration"
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "settings/envelope_purge_configuration"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("purgeEnvelopes")
        public var purgeEnvelopes: String?
        @Named("redactPII")
        public var redactPii: String?
        @Named("removeTabsAndEnvelopeAttachments")
        public var removeTabsAndEnvelopeAttachments: String?
        @Named("retentionDays")
        public var retentionDays: String?

        public init(purgeEnvelopes: String? = nil, redactPii: String? = nil, removeTabsAndEnvelopeAttachments: String? = nil, retentionDays: String? = nil) {
            self.purgeEnvelopes = purgeEnvelopes
            self.redactPii = redactPii
            self.removeTabsAndEnvelopeAttachments = removeTabsAndEnvelopeAttachments
            self.retentionDays = retentionDays
        }
    }
}
