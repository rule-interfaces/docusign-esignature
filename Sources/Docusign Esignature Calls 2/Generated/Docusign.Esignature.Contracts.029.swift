public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Workflow {
    public struct Step: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let workflowStepId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow {
    public func step(_ workflowStepId: String) -> Docusign.Esignature.Path.Account.Envelope.Workflow.Step {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, workflowStepId: workflowStepId)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow.Step {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkflowStep {
        try await self.contract.accounts.envelopes.workflow.steps.get(accountId: self.accountId, envelopeId: self.envelopeId, workflowStepId: self.workflowStepId)
    }

    public func update(
        action: String? = nil,
        completedDate: String? = nil,
        delayedRouting: Docusign.Esignature.DelayedRouting? = nil,
        itemId: String? = nil,
        recipientRouting: Docusign.Esignature.RecipientRouting? = nil,
        status: String? = nil,
        triggeredDate: String? = nil,
        triggerOnItem: String? = nil,
        workflowStepId: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkflowStep {
        try await self.contract.accounts.envelopes.workflow.steps.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            workflowStepId: self.workflowStepId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Request.Update(
                action: action,
                completedDate: completedDate,
                delayedRouting: delayedRouting,
                itemId: itemId,
                recipientRouting: recipientRouting,
                status: status,
                triggeredDate: triggeredDate,
                triggerOnItem: triggerOnItem,
                workflowStepId: workflowStepId
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.workflow.steps.delete(accountId: self.accountId, envelopeId: self.envelopeId, workflowStepId: self.workflowStepId)
    }
}
