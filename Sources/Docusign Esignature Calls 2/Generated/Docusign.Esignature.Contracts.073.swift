public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.Template.Recipients {
    public struct DocumentVisibility: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Recipients {
    public var documentVisibility: Docusign.Esignature.Path.Account.Template.Recipients.DocumentVisibility { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.Recipients.DocumentVisibility {
    public func update(documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentVisibilityList {
        try await self.contract.accounts.templates.recipients.documentVisibility.update(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.Request.UpdateAccountIdTemplateIdRequest(documentVisibility: documentVisibility)
        )
    }
}
