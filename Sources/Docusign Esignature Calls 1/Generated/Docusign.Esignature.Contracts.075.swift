public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct SearchFolders: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var searchFolders: Docusign.Esignature.Path.Account.SearchFolders { .init(contract: contract, accountId: accountId) }
}
