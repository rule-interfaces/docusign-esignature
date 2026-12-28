import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import JSON

extension Docusign.Esignature.Path.Account.Connect {
    public struct Failure: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let failureId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public func failure(_ failureId: String) -> Docusign.Esignature.Path.Account.Connect.Failure { .init(contract: contract, accountId: accountId, failureId: failureId) }
}

extension Docusign.Esignature.Path.Account.Connect.Failure {
    public func delete() async throws(Docusign.Esignature.Failure) -> JSON { try await self.contract.accounts.connect.failures.delete(accountId: self.accountId, failureId: self.failureId) }
}
