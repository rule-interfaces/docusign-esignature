public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Template.Document {
    public struct HtmlDefinitions: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Document {
    public var htmlDefinitions: Docusign.Esignature.Path.Account.Template.Document.HtmlDefinitions { .init(contract: contract, accountId: accountId, templateId: templateId, documentId: documentId) }
}

extension Docusign.Esignature.Path.Account.Template.Document.HtmlDefinitions {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitionOriginals {
        try await self.contract.accounts.templates.documents.htmlDefinitions.list(accountId: self.accountId, templateId: self.templateId, documentId: self.documentId)
    }
}
