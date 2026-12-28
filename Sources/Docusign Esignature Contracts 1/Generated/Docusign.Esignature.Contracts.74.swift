import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflow: Workflow.Interface, Sendable {
        public protocol Interface {
            var scheduledSending: DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending { get }
            var steps: DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps { get }
            func get(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workflow
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workflow
            func delete(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("currentWorkflowStepId")
        public var currentWorkflowStepId: String?
        @Named("resumeDate")
        public var resumeDate: String?
        @Named("scheduledSending")
        public var scheduledSending: Docusign.Esignature.ScheduledSending?
        @Named("workflowStatus")
        public var workflowStatus: String?
        @Named("workflowSteps")
        public var workflowSteps: [Docusign.Esignature.WorkflowStep]?

        public init(
            currentWorkflowStepId: String? = nil,
            resumeDate: String? = nil,
            scheduledSending: Docusign.Esignature.ScheduledSending? = nil,
            workflowStatus: String? = nil,
            workflowSteps: [Docusign.Esignature.WorkflowStep]? = nil
        ) {
            self.currentWorkflowStepId = currentWorkflowStepId
            self.resumeDate = resumeDate
            self.scheduledSending = scheduledSending
            self.workflowStatus = workflowStatus
            self.workflowSteps = workflowSteps
        }
    }
}
