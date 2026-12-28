import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct SignatureProviders: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var signatureProviders: Docusign.Esignature.Path.Account.SignatureProviders { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.SignatureProviders {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignatureProviders {
        try await self.contract.accounts.signatureProviders.list(accountId: self.accountId)
    }
}
