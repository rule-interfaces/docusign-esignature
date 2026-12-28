public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Shares: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var shares: Docusign.Esignature.Path.Account.Envelope.Shares { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Shares {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesSharesResponse {
        try await self.contract.accounts.envelopes.shares.list(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func create(shares: [Docusign.Esignature.EnvelopesShareRequest]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesSharesResponse {
        try await self.contract.accounts.envelopes.shares.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.Create(shares: shares)
        )
    }

    public func update(shares: [Docusign.Esignature.EnvelopesShareRequest]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesSharesResponse {
        try await self.contract.accounts.envelopes.shares.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.UpdateAccountIdEnvelopeIdRequest(shares: shares)
        )
    }

    public func delete(shares: [Docusign.Esignature.EnvelopesShareRequest]? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.shares.delete(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.DeleteAccountIdEnvelopeIdRequest(shares: shares)
        )
    }
}
