public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Recipient.Views {
    public struct IdentityManualReview: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let recipientId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient.Views {
    public var identityManualReview: Docusign.Esignature.Path.Account.Envelope.Recipient.Views.IdentityManualReview {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, recipientId: recipientId)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipient.Views.IdentityManualReview {
    public func create() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ViewUrl {
        try await self.contract.accounts.envelopes.recipients.views.identityManualReview.create(accountId: self.accountId, envelopeId: self.envelopeId, recipientId: self.recipientId)
    }
}
