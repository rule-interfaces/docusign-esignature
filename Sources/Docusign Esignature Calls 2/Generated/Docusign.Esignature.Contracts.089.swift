public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Template.Document.Page {
    public struct Tabs: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let documentId: String
        package let pageNumber: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Document.Page {
    public var tabs: Docusign.Esignature.Path.Account.Template.Document.Page.Tabs {
        .init(contract: contract, accountId: accountId, templateId: templateId, documentId: documentId, pageNumber: pageNumber)
    }
}

extension Docusign.Esignature.Path.Account.Template.Document.Page.Tabs {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentTabs {
        try await self.contract.accounts.templates.documents.pages.tabs.get(accountId: self.accountId, templateId: self.templateId, documentId: self.documentId, pageNumber: self.pageNumber)
    }
}
