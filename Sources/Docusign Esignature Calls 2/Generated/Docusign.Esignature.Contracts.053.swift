public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct Folder: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let folderId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func folder(_ folderId: String) -> Docusign.Esignature.Path.Account.Folder { .init(contract: contract, accountId: accountId, folderId: folderId) }
}

extension Docusign.Esignature.Path.Account.Folder {
    public func get(
        fromDate: String? = nil,
        includeItems: String? = nil,
        ownerEmail: String? = nil,
        ownerName: String? = nil,
        searchText: String? = nil,
        startPosition: String? = nil,
        status: String? = nil,
        toDate: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FolderItemsResponse {
        try await self.contract.accounts.folders.get(
            accountId: self.accountId,
            folderId: self.folderId,
            DocusignEsignatureContracts2.Accounts.Folders.Request.GetQuery(
                fromDate: fromDate,
                includeItems: includeItems,
                ownerEmail: ownerEmail,
                ownerName: ownerName,
                searchText: searchText,
                startPosition: startPosition,
                status: status,
                toDate: toDate
            )
        )
    }

    public func update(
        envelopeIds: [String]? = nil,
        folders: [Docusign.Esignature.Folder]? = nil,
        fromFolderId: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FoldersResponse {
        try await self.contract.accounts.folders.update(
            accountId: self.accountId,
            folderId: self.folderId,
            DocusignEsignatureContracts2.Accounts.Folders.Request.Update(envelopeIds: envelopeIds, folders: folders, fromFolderId: fromFolderId)
        )
    }
}
