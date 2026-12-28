public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User {
    public struct CloudStorageStep: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
        package let serviceId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public func cloudStorage(_ serviceId: String) -> Docusign.Esignature.Path.Account.User.CloudStorageStep { .init(contract: contract, accountId: accountId, userId: userId, serviceId: serviceId) }
}

extension Docusign.Esignature.Path.Account.User.CloudStorageStep {
    public func get(redirectUrl: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders {
        try await self.contract.accounts.users.cloudStorage.get(
            accountId: self.accountId,
            userId: self.userId,
            serviceId: self.serviceId,
            DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.GetQuery(redirectUrl: redirectUrl)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders {
        try await self.contract.accounts.users.cloudStorage.delete(accountId: self.accountId, userId: self.userId, serviceId: self.serviceId)
    }
}
