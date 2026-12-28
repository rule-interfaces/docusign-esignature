public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.ConnectConfiguration {
    public struct All: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let connectId: String
    }
}

extension Docusign.Esignature.Path.Account.ConnectConfiguration {
    public var all: Docusign.Esignature.Path.Account.ConnectConfiguration.All { .init(contract: contract, accountId: accountId, connectId: connectId) }
}
