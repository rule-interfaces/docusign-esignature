public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelopes {
    public struct Status: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelopes {
    public var status: Docusign.Esignature.Path.Account.Envelopes.Status { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Envelopes.Status {
    public func update(
        _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Status.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Status.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesInformation {
        try await self.contract.accounts.envelopes.status.update(accountId: self.accountId, query, request)
    }
}
