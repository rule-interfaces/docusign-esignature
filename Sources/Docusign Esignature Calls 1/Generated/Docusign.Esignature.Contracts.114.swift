import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct ConnectConfiguration: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let connectId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func connectConfiguration(_ connectId: String) -> Docusign.Esignature.Path.Account.ConnectConfiguration { .init(contract: contract, accountId: accountId, connectId: connectId) }
}

extension Docusign.Esignature.Path.Account.ConnectConfiguration {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectConfigResults {
        try await self.contract.accounts.connect.get(accountId: self.accountId, connectId: self.connectId)
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.connect.delete(accountId: self.accountId, connectId: self.connectId) }
}
