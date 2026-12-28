public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public struct InitialsImage: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let recipientId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public var initialsImage: Docusign.Esignature.Path.Account.Envelope.Recipient.InitialsImage { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, recipientId: recipientId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient.InitialsImage {
    public func get(includeChrome: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.envelopes.recipients.initialsImage.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            recipientId: self.recipientId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.InitialsImage.Request.GetQuery(includeChrome: includeChrome)
        )
    }

    public func update() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.recipients.initialsImage.update(accountId: self.accountId, envelopeId: self.envelopeId, recipientId: self.recipientId)
    }
}
