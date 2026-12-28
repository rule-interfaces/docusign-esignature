import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Connect {
    public struct Secret: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public var secret: Docusign.Esignature.Path.Account.Connect.Secret { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Connect.Secret {
    public func get() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.connect.secret.get(accountId: self.accountId) }

    public func create() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.connect.secret.create(accountId: self.accountId) }
}
