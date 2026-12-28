public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Template.Views {
    public struct Edit: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Views {
    public var edit: Docusign.Esignature.Path.Account.Template.Views.Edit { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.Views.Edit {
    public func create(
        returnUrl: String? = nil,
        settings: Docusign.Esignature.TemplateViewSettings? = nil,
        viewAccess: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ViewUrl {
        try await self.contract.accounts.templates.views.edit.create(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Views.Edit.Request.Create(returnUrl: returnUrl, settings: settings, viewAccess: viewAccess)
        )
    }
}
