import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Connect {
    public struct SecretStep: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let keyId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public func secret(_ keyId: String) -> Docusign.Esignature.Path.Account.Connect.SecretStep { .init(contract: contract, accountId: accountId, keyId: keyId) }
}

extension Docusign.Esignature.Path.Account.Connect.SecretStep {
    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.connect.secret.delete(accountId: self.accountId, keyId: self.keyId) }
}
