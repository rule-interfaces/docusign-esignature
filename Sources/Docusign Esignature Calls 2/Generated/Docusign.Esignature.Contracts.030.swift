public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Workflow.Step {
    public struct DelayedRouting: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let workflowStepId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow.Step {
    public var delayedRouting: Docusign.Esignature.Path.Account.Envelope.Workflow.Step.DelayedRouting {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, workflowStepId: workflowStepId)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow.Step.DelayedRouting {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DelayedRouting {
        try await self.contract.accounts.envelopes.workflow.steps.delayedRouting.get(accountId: self.accountId, envelopeId: self.envelopeId, workflowStepId: self.workflowStepId)
    }

    public func update(
        resumeDate: String? = nil,
        rules: [Docusign.Esignature.EnvelopeDelayRule]? = nil,
        status: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DelayedRouting {
        try await self.contract.accounts.envelopes.workflow.steps.delayedRouting.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            workflowStepId: self.workflowStepId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting.Request.Update(resumeDate: resumeDate, rules: rules, status: status)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.workflow.steps.delayedRouting.delete(accountId: self.accountId, envelopeId: self.envelopeId, workflowStepId: self.workflowStepId)
    }
}
