public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Recipient: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let recipientId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public func recipient(_ recipientId: String) -> Docusign.Esignature.Path.Account.Envelope.Recipient {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, recipientId: recipientId)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipients {
        try await self.contract.accounts.envelopes.recipients.delete(accountId: self.accountId, envelopeId: self.envelopeId, recipientId: self.recipientId)
    }

    public func identityProofToken(tokenScopes: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.IdEvidenceResourceToken {
        try await self.contract.accounts.envelopes.recipients.identityProofToken(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            recipientId: self.recipientId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.IdentityProofTokenQuery(tokenScopes: tokenScopes)
        )
    }
}
