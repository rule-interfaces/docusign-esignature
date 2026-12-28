public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Connect {
    public struct Envelopes: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public var envelopes: Docusign.Esignature.Path.Account.Connect.Envelopes { .init(contract: contract, accountId: accountId) }
}
