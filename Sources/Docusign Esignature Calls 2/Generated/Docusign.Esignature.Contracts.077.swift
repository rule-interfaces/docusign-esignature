public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Template {
    public struct Workflow: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template {
    public var workflow: Docusign.Esignature.Path.Account.Template.Workflow { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.Workflow {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workflow {
        try await self.contract.accounts.templates.workflow.get(accountId: self.accountId, templateId: self.templateId)
    }

    public func update(
        currentWorkflowStepId: String? = nil,
        resumeDate: String? = nil,
        scheduledSending: Docusign.Esignature.ScheduledSending? = nil,
        workflowStatus: String? = nil,
        workflowSteps: [Docusign.Esignature.WorkflowStep]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workflow {
        try await self.contract.accounts.templates.workflow.update(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Workflow.Request.Update(
                currentWorkflowStepId: currentWorkflowStepId,
                resumeDate: resumeDate,
                scheduledSending: scheduledSending,
                workflowStatus: workflowStatus,
                workflowSteps: workflowSteps
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.templates.workflow.delete(accountId: self.accountId, templateId: self.templateId) }
}
