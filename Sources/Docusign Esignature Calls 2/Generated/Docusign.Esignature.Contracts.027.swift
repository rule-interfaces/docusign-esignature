public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Workflow {
    public struct ScheduledSending: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow {
    public var scheduledSending: Docusign.Esignature.Path.Account.Envelope.Workflow.ScheduledSending { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Workflow.ScheduledSending {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ScheduledSending {
        try await self.contract.accounts.envelopes.workflow.scheduledSending.get(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func update(
        bulkListId: String? = nil,
        resumeDate: String? = nil,
        rules: [Docusign.Esignature.EnvelopeDelayRule]? = nil,
        status: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ScheduledSending {
        try await self.contract.accounts.envelopes.workflow.scheduledSending.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Request.Update(bulkListId: bulkListId, resumeDate: resumeDate, rules: rules, status: status)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.workflow.scheduledSending.delete(accountId: self.accountId, envelopeId: self.envelopeId)
    }
}
