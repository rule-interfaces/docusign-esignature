public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.User.Profile {
    public struct Image: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User.Profile {
    public var image: Docusign.Esignature.Path.Account.User.Profile.Image { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.Profile.Image {
    public func get(encoding: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.users.profile.image.get(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Request.GetQuery(encoding: encoding)
        )
    }

    public func update() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.users.profile.image.update(accountId: self.accountId, userId: self.userId) }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.users.profile.image.delete(accountId: self.accountId, userId: self.userId) }
}
