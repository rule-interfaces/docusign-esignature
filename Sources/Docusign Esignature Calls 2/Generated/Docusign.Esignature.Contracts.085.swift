public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Template.Document {
    public struct Pages: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Document {
    public var pages: Docusign.Esignature.Path.Account.Template.Document.Pages { .init(contract: contract, accountId: accountId, templateId: templateId, documentId: documentId) }
}

extension Docusign.Esignature.Path.Account.Template.Document.Pages {
    public func list(
        count: String? = nil,
        dpi: String? = nil,
        maxHeight: String? = nil,
        maxWidth: String? = nil,
        nocache: String? = nil,
        showChanges: String? = nil,
        startPosition: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PageImages {
        try await self.contract.accounts.templates.documents.pages.list(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Request.ListQuery(
                count: count,
                dpi: dpi,
                maxHeight: maxHeight,
                maxWidth: maxWidth,
                nocache: nocache,
                showChanges: showChanges,
                startPosition: startPosition
            )
        )
    }
}
