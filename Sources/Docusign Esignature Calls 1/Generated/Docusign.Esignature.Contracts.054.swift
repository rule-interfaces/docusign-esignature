import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Connect.Envelope {
    public struct RetryQueue: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect.Envelope {
    public var retryQueue: Docusign.Esignature.Path.Account.Connect.Envelope.RetryQueue { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Connect.Envelope.RetryQueue {
    public func update() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectFailureResults {
        try await self.contract.accounts.connect.envelopes.retryQueue.update(accountId: self.accountId, envelopeId: self.envelopeId)
    }
}
