public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Template.Workflow.Step {
    public struct DelayedRouting: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let workflowStepId: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Workflow.Step {
    public var delayedRouting: Docusign.Esignature.Path.Account.Template.Workflow.Step.DelayedRouting {
        .init(contract: contract, accountId: accountId, templateId: templateId, workflowStepId: workflowStepId)
    }
}

extension Docusign.Esignature.Path.Account.Template.Workflow.Step.DelayedRouting {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DelayedRouting {
        try await self.contract.accounts.templates.workflow.steps.delayedRouting.get(accountId: self.accountId, templateId: self.templateId, workflowStepId: self.workflowStepId)
    }

    public func update(
        resumeDate: String? = nil,
        rules: [Docusign.Esignature.EnvelopeDelayRule]? = nil,
        status: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DelayedRouting {
        try await self.contract.accounts.templates.workflow.steps.delayedRouting.update(
            accountId: self.accountId,
            templateId: self.templateId,
            workflowStepId: self.workflowStepId,
            DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Request.Update(resumeDate: resumeDate, rules: rules, status: status)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.templates.workflow.steps.delayedRouting.delete(accountId: self.accountId, templateId: self.templateId, workflowStepId: self.workflowStepId)
    }
}
