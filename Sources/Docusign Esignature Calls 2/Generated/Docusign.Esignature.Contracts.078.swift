public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Template.Workflow {
    public struct ScheduledSending: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Workflow {
    public var scheduledSending: Docusign.Esignature.Path.Account.Template.Workflow.ScheduledSending { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.Workflow.ScheduledSending {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ScheduledSending {
        try await self.contract.accounts.templates.workflow.scheduledSending.get(accountId: self.accountId, templateId: self.templateId)
    }

    public func update(
        bulkListId: String? = nil,
        resumeDate: String? = nil,
        rules: [Docusign.Esignature.EnvelopeDelayRule]? = nil,
        status: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ScheduledSending {
        try await self.contract.accounts.templates.workflow.scheduledSending.update(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Workflow.ScheduledSending.Request.Update(bulkListId: bulkListId, resumeDate: resumeDate, rules: rules, status: status)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.templates.workflow.scheduledSending.delete(accountId: self.accountId, templateId: self.templateId)
    }
}
