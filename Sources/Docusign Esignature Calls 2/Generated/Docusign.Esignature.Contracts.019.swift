public import Docusign_Esignature_Calls_1

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Views: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var views: Docusign.Esignature.Path.Account.Envelope.Views { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}
