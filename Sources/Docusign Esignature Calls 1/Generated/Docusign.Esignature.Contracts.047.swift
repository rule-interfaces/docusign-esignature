public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Connect.Envelopes {
    public struct Publish: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect.Envelopes {
    public var publish: Docusign.Esignature.Path.Account.Connect.Envelopes.Publish { .init(contract: contract, accountId: accountId) }
}
