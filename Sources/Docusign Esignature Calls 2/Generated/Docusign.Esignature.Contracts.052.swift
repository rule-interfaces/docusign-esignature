public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Share: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let shareId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public func share(_ shareId: String) -> Docusign.Esignature.Path.Account.Envelope.Share { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, shareId: shareId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Share {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesShareResponse {
        try await self.contract.accounts.envelopes.shares.get(accountId: self.accountId, envelopeId: self.envelopeId, shareId: self.shareId)
    }

    public func update(customMessage: String? = nil, permission: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesShareResponse {
        try await self.contract.accounts.envelopes.shares.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            shareId: self.shareId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.UpdateAccountIdEnvelopeIdShareId(customMessage: customMessage, permission: permission)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.shares.delete(accountId: self.accountId, envelopeId: self.envelopeId, shareId: self.shareId)
    }
}
