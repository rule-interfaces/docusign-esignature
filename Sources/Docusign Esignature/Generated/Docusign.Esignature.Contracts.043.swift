public import Docusign_Esignature_Calls_1

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public struct Views: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let recipientId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public var views: Docusign.Esignature.Path.Account.Envelope.Recipient.Views { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, recipientId: recipientId) }
}
