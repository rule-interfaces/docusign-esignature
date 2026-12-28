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
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            var delayedRouting: DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting { get }
            func create(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkflowStep
            func get(accountId: String, envelopeId: String, workflowStepId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkflowStep
            func update(
                accountId: String,
                envelopeId: String,
                workflowStepId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkflowStep
            func delete(accountId: String, envelopeId: String, workflowStepId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow/steps"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow/steps"
        \.workflowStepId
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow/steps"
        \.workflowStepId
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "workflow/steps"
        \.workflowStepId
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("completedDate")
        public var completedDate: String?
        @Named("delayedRouting")
        public var delayedRouting: Docusign.Esignature.DelayedRouting?
        @Named("itemId")
        public var itemId: String?
        @Named("recipientRouting")
        public var recipientRouting: Docusign.Esignature.RecipientRouting?
        public var status: String?
        @Named("triggeredDate")
        public var triggeredDate: String?
        @Named("triggerOnItem")
        public var triggerOnItem: String?
        @Named("workflowStepId")
        public var workflowStepId: String?

        public init(
            action: String? = nil,
            completedDate: String? = nil,
            delayedRouting: Docusign.Esignature.DelayedRouting? = nil,
            itemId: String? = nil,
            recipientRouting: Docusign.Esignature.RecipientRouting? = nil,
            status: String? = nil,
            triggeredDate: String? = nil,
            triggerOnItem: String? = nil,
            workflowStepId: String? = nil
        ) {
            self.action = action
            self.completedDate = completedDate
            self.delayedRouting = delayedRouting
            self.itemId = itemId
            self.recipientRouting = recipientRouting
            self.status = status
            self.triggeredDate = triggeredDate
            self.triggerOnItem = triggerOnItem
            self.workflowStepId = workflowStepId
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("completedDate")
        public var completedDate: String?
        @Named("delayedRouting")
        public var delayedRouting: Docusign.Esignature.DelayedRouting?
        @Named("itemId")
        public var itemId: String?
        @Named("recipientRouting")
        public var recipientRouting: Docusign.Esignature.RecipientRouting?
        public var status: String?
        @Named("triggeredDate")
        public var triggeredDate: String?
        @Named("triggerOnItem")
        public var triggerOnItem: String?
        @Named("workflowStepId")
        public var workflowStepId: String?

        public init(
            action: String? = nil,
            completedDate: String? = nil,
            delayedRouting: Docusign.Esignature.DelayedRouting? = nil,
            itemId: String? = nil,
            recipientRouting: Docusign.Esignature.RecipientRouting? = nil,
            status: String? = nil,
            triggeredDate: String? = nil,
            triggerOnItem: String? = nil,
            workflowStepId: String? = nil
        ) {
            self.action = action
            self.completedDate = completedDate
            self.delayedRouting = delayedRouting
            self.itemId = itemId
            self.recipientRouting = recipientRouting
            self.status = status
            self.triggeredDate = triggeredDate
            self.triggerOnItem = triggerOnItem
            self.workflowStepId = workflowStepId
        }
    }
}
