public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.Template.Recipient {
    public struct DocumentVisibility: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let recipientId: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Recipient {
    public var documentVisibility: Docusign.Esignature.Path.Account.Template.Recipient.DocumentVisibility {
        .init(contract: contract, accountId: accountId, templateId: templateId, recipientId: recipientId)
    }
}

extension Docusign.Esignature.Path.Account.Template.Recipient.DocumentVisibility {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentVisibilityList {
        try await self.contract.accounts.templates.recipients.documentVisibility.list(accountId: self.accountId, templateId: self.templateId, recipientId: self.recipientId)
    }

    public func update(documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentVisibilityList {
        try await self.contract.accounts.templates.recipients.documentVisibility.update(
            accountId: self.accountId,
            templateId: self.templateId,
            recipientId: self.recipientId,
            DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.Request.UpdateAccountIdTemplateIdRecipientId(documentVisibility: documentVisibility)
        )
    }
}
