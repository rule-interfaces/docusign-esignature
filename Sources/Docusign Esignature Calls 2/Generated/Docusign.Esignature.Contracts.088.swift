public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Template.Document.Page {
    public struct PageImage: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let documentId: String
        package let pageNumber: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Document.Page {
    public var pageImage: Docusign.Esignature.Path.Account.Template.Document.Page.PageImage {
        .init(contract: contract, accountId: accountId, templateId: templateId, documentId: documentId, pageNumber: pageNumber)
    }
}

extension Docusign.Esignature.Path.Account.Template.Document.Page.PageImage {
    public func get(dpi: String? = nil, maxHeight: String? = nil, maxWidth: String? = nil, showChanges: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.templates.documents.pages.pageImage.get(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            pageNumber: self.pageNumber,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Request.GetQuery(dpi: dpi, maxHeight: maxHeight, maxWidth: maxWidth, showChanges: showChanges)
        )
    }

    public func update(password: String? = nil, rotate: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.templates.documents.pages.pageImage.update(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            pageNumber: self.pageNumber,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Request.Update(password: password, rotate: rotate)
        )
    }
}
