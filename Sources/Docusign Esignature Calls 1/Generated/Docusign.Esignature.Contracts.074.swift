import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct Seals: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var seals: Docusign.Esignature.Path.Account.Seals { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Seals {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSealProviders { try await self.contract.accounts.seals.list(accountId: self.accountId) }
}
