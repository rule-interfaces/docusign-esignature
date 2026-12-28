public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User {
    public struct CloudStorage: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public var cloudStorage: Docusign.Esignature.Path.Account.User.CloudStorage { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.CloudStorage {
    public func list(redirectUrl: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders {
        try await self.contract.accounts.users.cloudStorage.list(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.ListQuery(redirectUrl: redirectUrl)
        )
    }

    public func create(storageProviders: [Docusign.Esignature.CloudStorageProvider]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders {
        try await self.contract.accounts.users.cloudStorage.create(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.Create(storageProviders: storageProviders)
        )
    }

    public func delete(storageProviders: [Docusign.Esignature.CloudStorageProvider]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders {
        try await self.contract.accounts.users.cloudStorage.delete(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.DeleteAccountIdUserIdRequest(storageProviders: storageProviders)
        )
    }
}
