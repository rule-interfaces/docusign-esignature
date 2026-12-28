import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.Templates {
    public struct AutoMatch: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Templates {
    public var autoMatch: Docusign.Esignature.Path.Account.Templates.AutoMatch { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Templates.AutoMatch {
    public func update(templates: [Docusign.Esignature.TemplateAutoMatch]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateAutoMatchList {
        try await self.contract.accounts.templates.autoMatch.update(accountId: self.accountId, DocusignEsignatureContracts2.Accounts.Templates.AutoMatch.Request.Update(templates: templates))
    }
}
