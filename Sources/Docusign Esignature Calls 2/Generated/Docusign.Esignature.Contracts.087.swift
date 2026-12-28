public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Template.Document {
    public struct Page: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let documentId: String
        package let pageNumber: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Document {
    public func page(_ pageNumber: String) -> Docusign.Esignature.Path.Account.Template.Document.Page {
        .init(contract: contract, accountId: accountId, templateId: templateId, documentId: documentId, pageNumber: pageNumber)
    }
}

extension Docusign.Esignature.Path.Account.Template.Document.Page {
    public func delete(password: String? = nil, rotate: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.templates.documents.pages.delete(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            pageNumber: self.pageNumber,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Request.Delete(password: password, rotate: rotate)
        )
    }
}
