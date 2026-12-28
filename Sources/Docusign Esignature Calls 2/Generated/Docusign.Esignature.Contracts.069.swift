public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Template {
    public struct HtmlDefinitions: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template {
    public var htmlDefinitions: Docusign.Esignature.Path.Account.Template.HtmlDefinitions { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.HtmlDefinitions {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitionOriginals {
        try await self.contract.accounts.templates.htmlDefinitions.list(accountId: self.accountId, templateId: self.templateId)
    }
}
