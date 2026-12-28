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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScheduledSending: ScheduledSending.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ScheduledSending
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ScheduledSending
            func delete(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow/scheduledSending"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow/scheduledSending"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow/scheduledSending"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("bulkListId")
        public var bulkListId: String?
        @Named("resumeDate")
        public var resumeDate: String?
        public var rules: [Docusign.Esignature.EnvelopeDelayRule]?
        public var status: String?

        public init(bulkListId: String? = nil, resumeDate: String? = nil, rules: [Docusign.Esignature.EnvelopeDelayRule]? = nil, status: String? = nil) {
            self.bulkListId = bulkListId
            self.resumeDate = resumeDate
            self.rules = rules
            self.status = status
        }
    }
}
