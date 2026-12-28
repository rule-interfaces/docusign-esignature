public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public struct SignatureImage: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let recipientId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public var signatureImage: Docusign.Esignature.Path.Account.Envelope.Recipient.SignatureImage { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, recipientId: recipientId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient.SignatureImage {
    public func get(includeChrome: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.envelopes.recipients.signatureImage.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            recipientId: self.recipientId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Request.GetQuery(includeChrome: includeChrome)
        )
    }

    public func update() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.recipients.signatureImage.update(accountId: self.accountId, envelopeId: self.envelopeId, recipientId: self.recipientId)
    }
}
