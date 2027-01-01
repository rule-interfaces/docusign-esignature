public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Comments: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var comments: Docusign.Esignature.Path.Account.Envelope.Comments { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}
