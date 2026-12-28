public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.User {
    public struct Signatures: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public var signatures: Docusign.Esignature.Path.Account.User.Signatures { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.Signatures {
    public func list(stampType: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignaturesInformation {
        try await self.contract.accounts.users.signatures.list(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.ListQuery(stampType: stampType)
        )
    }

    public func create(userSignatures: [Docusign.Esignature.UserSignature]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignaturesInformation {
        try await self.contract.accounts.users.signatures.create(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.Create(userSignatures: userSignatures)
        )
    }

    public func update(userSignatures: [Docusign.Esignature.UserSignature]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignaturesInformation {
        try await self.contract.accounts.users.signatures.update(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdRequest(userSignatures: userSignatures)
        )
    }
}
