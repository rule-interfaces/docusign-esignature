public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public struct Signature: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let recipientId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public var signature: Docusign.Esignature.Path.Account.Envelope.Recipient.Signature { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, recipientId: recipientId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient.Signature {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature {
        try await self.contract.accounts.envelopes.recipients.signature.get(accountId: self.accountId, envelopeId: self.envelopeId, recipientId: self.recipientId)
    }
}
