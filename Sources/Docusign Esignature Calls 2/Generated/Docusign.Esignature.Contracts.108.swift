public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User {
    public struct Signature: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
        package let signatureId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public func signature(_ signatureId: String) -> Docusign.Esignature.Path.Account.User.Signature { .init(contract: contract, accountId: accountId, userId: userId, signatureId: signatureId) }
}

extension Docusign.Esignature.Path.Account.User.Signature {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature {
        try await self.contract.accounts.users.signatures.get(accountId: self.accountId, userId: self.userId, signatureId: self.signatureId)
    }

    public func update(
        _ query: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdQuery2,
        _ request: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdQuery
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature {
        try await self.contract.accounts.users.signatures.update(accountId: self.accountId, userId: self.userId, signatureId: self.signatureId, query, request)
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.users.signatures.delete(accountId: self.accountId, userId: self.userId, signatureId: self.signatureId)
    }
}
