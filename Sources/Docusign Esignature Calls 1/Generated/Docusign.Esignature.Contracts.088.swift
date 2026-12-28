import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct SupportedLanguages: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var supportedLanguages: Docusign.Esignature.Path.Account.SupportedLanguages { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.SupportedLanguages {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SupportedLanguages { try await self.contract.accounts.supportedLanguages.list(accountId: self.accountId) }
}
