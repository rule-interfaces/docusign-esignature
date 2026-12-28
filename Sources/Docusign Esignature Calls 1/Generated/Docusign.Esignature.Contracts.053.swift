public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Connect {
    public struct Envelope: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public func envelope(_ envelopeId: String) -> Docusign.Esignature.Path.Account.Connect.Envelope { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}
