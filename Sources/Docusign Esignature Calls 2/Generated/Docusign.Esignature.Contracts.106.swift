public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User.CloudStorageStep {
    public struct Folders: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
        package let serviceId: String
    }
}

extension Docusign.Esignature.Path.Account.User.CloudStorageStep {
    public var folders: Docusign.Esignature.Path.Account.User.CloudStorageStep.Folders { .init(contract: contract, accountId: accountId, userId: userId, serviceId: serviceId) }
}

extension Docusign.Esignature.Path.Account.User.CloudStorageStep.Folders {
    public func list(
        cloudStorageFolderPath: String? = nil,
        count: String? = nil,
        order: String? = nil,
        orderBy: String? = nil,
        searchText: String? = nil,
        startPosition: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ExternalFolder {
        try await self.contract.accounts.users.cloudStorage.folders.list(
            accountId: self.accountId,
            userId: self.userId,
            serviceId: self.serviceId,
            DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Request.ListQuery(
                cloudStorageFolderPath: cloudStorageFolderPath,
                count: count,
                order: order,
                orderBy: orderBy,
                searchText: searchText,
                startPosition: startPosition
            )
        )
    }
}
