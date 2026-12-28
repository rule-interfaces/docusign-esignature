public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User.CloudStorageStep {
    public struct Folder: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
        package let serviceId: String
        package let folderId: String
    }
}

extension Docusign.Esignature.Path.Account.User.CloudStorageStep {
    public func folder(_ folderId: String) -> Docusign.Esignature.Path.Account.User.CloudStorageStep.Folder {
        .init(contract: contract, accountId: accountId, userId: userId, serviceId: serviceId, folderId: folderId)
    }
}

extension Docusign.Esignature.Path.Account.User.CloudStorageStep.Folder {
    public func get(
        cloudStorageFolderPath: String? = nil,
        cloudStorageFolderidPlain: String? = nil,
        count: String? = nil,
        order: String? = nil,
        orderBy: String? = nil,
        searchText: String? = nil,
        skyDriveSkipToken: String? = nil,
        startPosition: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ExternalFolder {
        try await self.contract.accounts.users.cloudStorage.folders.get(
            accountId: self.accountId,
            userId: self.userId,
            serviceId: self.serviceId,
            folderId: self.folderId,
            DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Request.GetQuery(
                cloudStorageFolderPath: cloudStorageFolderPath,
                cloudStorageFolderidPlain: cloudStorageFolderidPlain,
                count: count,
                order: order,
                orderBy: orderBy,
                searchText: searchText,
                skyDriveSkipToken: skyDriveSkipToken,
                startPosition: startPosition
            )
        )
    }
}
