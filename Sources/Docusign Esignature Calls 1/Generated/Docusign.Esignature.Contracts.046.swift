import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Connect.Envelopes {
    public struct RetryQueue: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect.Envelopes {
    public var retryQueue: Docusign.Esignature.Path.Account.Connect.Envelopes.RetryQueue { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Connect.Envelopes.RetryQueue {
    public func update(envelopeIds: [String]? = nil, synchronous: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectFailureResults {
        try await self.contract.accounts.connect.envelopes.retryQueue.update(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.Request.UpdateAccountIdRequest(envelopeIds: envelopeIds, synchronous: synchronous)
        )
    }
}
