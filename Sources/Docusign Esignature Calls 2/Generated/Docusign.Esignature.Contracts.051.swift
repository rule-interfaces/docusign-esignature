public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public struct ConsumerDisclosureStep: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let recipientId: String
        package let langCode: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient {
    public func consumerDisclosure(_ langCode: String) -> Docusign.Esignature.Path.Account.Envelope.Recipient.ConsumerDisclosureStep {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, recipientId: recipientId, langCode: langCode)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient.ConsumerDisclosureStep {
    public func get(langCode: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConsumerDisclosure {
        try await self.contract.accounts.envelopes.recipients.consumerDisclosure.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            recipientId: self.recipientId,
            langCode: self.langCode,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.Request.GetAccountIdEnvelopeIdRecipientIdLangCodeQuery(langCode: langCode)
        )
    }
}
