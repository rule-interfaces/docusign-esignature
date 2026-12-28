public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct Views: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var views: Docusign.Esignature.Path.Account.Views { .init(contract: contract, accountId: accountId) }
}
