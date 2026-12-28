public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public struct ConsumerDisclosure: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let recipientId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public var consumerDisclosure: Docusign.Esignature.Path.Account.Envelope.Recipient.ConsumerDisclosure {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, recipientId: recipientId)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient.ConsumerDisclosure {
    public func get(langCode: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConsumerDisclosure {
        try await self.contract.accounts.envelopes.recipients.consumerDisclosure.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            recipientId: self.recipientId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.Request.GetAccountIdEnvelopeIdRecipientIdQuery(langCode: langCode)
        )
    }
}
