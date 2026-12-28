import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct CaptiveRecipient: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let recipientPart: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func captiveRecipient(_ recipientPart: String) -> Docusign.Esignature.Path.Account.CaptiveRecipient { .init(contract: contract, accountId: accountId, recipientPart: recipientPart) }
}

extension Docusign.Esignature.Path.Account.CaptiveRecipient {
    public func delete(captiveRecipients: [Docusign.Esignature.CaptiveRecipient]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CaptiveRecipientInformation {
        try await self.contract.accounts.captiveRecipients.delete(
            accountId: self.accountId,
            recipientPart: self.recipientPart,
            DocusignEsignatureContracts1.Accounts.CaptiveRecipients.Request.Delete(captiveRecipients: captiveRecipients)
        )
    }
}
