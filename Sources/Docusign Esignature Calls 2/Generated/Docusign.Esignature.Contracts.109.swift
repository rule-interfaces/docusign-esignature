public import Byte
public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User {
    public struct SignatureImage: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
        package let signatureId: String
        package let imageType: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public func signatureImage(_ signatureId: String, _ imageType: String) -> Docusign.Esignature.Path.Account.User.SignatureImage {
        .init(contract: contract, accountId: accountId, userId: userId, signatureId: signatureId, imageType: imageType)
    }
}

extension Docusign.Esignature.Path.Account.User.SignatureImage {
    public func get(includeChrome: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.users.signatures.get(
            accountId: self.accountId,
            userId: self.userId,
            signatureId: self.signatureId,
            imageType: self.imageType,
            DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.GetAccountIdUserIdSignatureIdImageTypeQuery(includeChrome: includeChrome)
        )
    }

    public func update(
        _ query: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdImageTypeQuery,
        _ request: [Byte]
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature {
        try await self.contract.accounts.users.signatures.update(accountId: self.accountId, userId: self.userId, signatureId: self.signatureId, imageType: self.imageType, query, request)
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature {
        try await self.contract.accounts.users.signatures.delete(accountId: self.accountId, userId: self.userId, signatureId: self.signatureId, imageType: self.imageType)
    }
}
