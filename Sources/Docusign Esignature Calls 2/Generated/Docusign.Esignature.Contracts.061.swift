public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct Signature: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let signatureId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func signature(_ signatureId: String) -> Docusign.Esignature.Path.Account.Signature { .init(contract: contract, accountId: accountId, signatureId: signatureId) }
}

extension Docusign.Esignature.Path.Account.Signature {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature {
        try await self.contract.accounts.signatures.get(accountId: self.accountId, signatureId: self.signatureId)
    }

    public func update(
        _ query: DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdQuery2,
        _ request: DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdQuery
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature {
        try await self.contract.accounts.signatures.update(accountId: self.accountId, signatureId: self.signatureId, query, request)
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.signatures.delete(accountId: self.accountId, signatureId: self.signatureId) }
}
