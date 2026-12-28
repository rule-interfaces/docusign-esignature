public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope.Recipients {
    public struct DocumentVisibility: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipients {
    public var documentVisibility: Docusign.Esignature.Path.Account.Envelope.Recipients.DocumentVisibility { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipients.DocumentVisibility {
    public func update(documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentVisibilityList {
        try await self.contract.accounts.envelopes.recipients.documentVisibility.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.Request.UpdateAccountIdEnvelopeIdRequest(documentVisibility: documentVisibility)
        )
    }
}
