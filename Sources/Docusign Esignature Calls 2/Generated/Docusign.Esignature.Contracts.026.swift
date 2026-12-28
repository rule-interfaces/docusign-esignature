public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Workflow: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var workflow: Docusign.Esignature.Path.Account.Envelope.Workflow { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workflow {
        try await self.contract.accounts.envelopes.workflow.get(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func update(
        currentWorkflowStepId: String? = nil,
        resumeDate: String? = nil,
        scheduledSending: Docusign.Esignature.ScheduledSending? = nil,
        workflowStatus: String? = nil,
        workflowSteps: [Docusign.Esignature.WorkflowStep]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workflow {
        try await self.contract.accounts.envelopes.workflow.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Request.Update(
                currentWorkflowStepId: currentWorkflowStepId,
                resumeDate: resumeDate,
                scheduledSending: scheduledSending,
                workflowStatus: workflowStatus,
                workflowSteps: workflowSteps
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.envelopes.workflow.delete(accountId: self.accountId, envelopeId: self.envelopeId) }
}
