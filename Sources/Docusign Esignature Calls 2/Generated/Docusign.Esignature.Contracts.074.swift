public import Docusign_Esignature_Calls_1

extension Docusign.Esignature.Path.Account.Template {
    public struct Views: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template {
    public var views: Docusign.Esignature.Path.Account.Template.Views { .init(contract: contract, accountId: accountId, templateId: templateId) }
}
