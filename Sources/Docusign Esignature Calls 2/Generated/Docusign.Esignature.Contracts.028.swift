public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Workflow {
    public struct Steps: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow {
    public var steps: Docusign.Esignature.Path.Account.Envelope.Workflow.Steps { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow.Steps {
    public func create(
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
        try await self.contract.accounts.envelopes.workflow.steps.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Request.Create(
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
}
