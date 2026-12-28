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

extension DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DelayedRouting: DelayedRouting.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, templateId: String, workflowStepId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DelayedRouting
            func update(
                accountId: String,
                templateId: String,
                workflowStepId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DelayedRouting
            func delete(accountId: String, templateId: String, workflowStepId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "workflow/steps"
        \.workflowStepId
        "delayedRouting"
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "workflow/steps"
        \.workflowStepId
        "delayedRouting"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "workflow/steps"
        \.workflowStepId
        "delayedRouting"
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("resumeDate")
        public var resumeDate: String?
        public var rules: [Docusign.Esignature.EnvelopeDelayRule]?
        public var status: String?

        public init(resumeDate: String? = nil, rules: [Docusign.Esignature.EnvelopeDelayRule]? = nil, status: String? = nil) {
            self.resumeDate = resumeDate
            self.rules = rules
            self.status = status
        }
    }
}
