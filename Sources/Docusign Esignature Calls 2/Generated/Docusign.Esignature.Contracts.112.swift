public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Workspace {
    public struct Folder: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let workspaceId: String
        package let folderId: String
    }
}

extension Docusign.Esignature.Path.Account.Workspace {
    public func folder(_ folderId: String) -> Docusign.Esignature.Path.Account.Workspace.Folder { .init(contract: contract, accountId: accountId, workspaceId: workspaceId, folderId: folderId) }
}

extension Docusign.Esignature.Path.Account.Workspace.Folder {
    public func get(
        count: String? = nil,
        includeFiles: String? = nil,
        includeSubFolders: String? = nil,
        includeThumbnails: String? = nil,
        includeUserDetail: String? = nil,
        startPosition: String? = nil,
        workspaceUserId: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkspaceFolderContents {
        try await self.contract.accounts.workspaces.folders.get(
            accountId: self.accountId,
            workspaceId: self.workspaceId,
            folderId: self.folderId,
            DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Request.GetQuery(
                count: count,
                includeFiles: includeFiles,
                includeSubFolders: includeSubFolders,
                includeThumbnails: includeThumbnails,
                includeUserDetail: includeUserDetail,
                startPosition: startPosition,
                workspaceUserId: workspaceUserId
            )
        )
    }

    public func delete(items: [Docusign.Esignature.WorkspaceItem]? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.workspaces.folders.delete(
            accountId: self.accountId,
            workspaceId: self.workspaceId,
            folderId: self.folderId,
            DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Request.Delete(items: items)
        )
    }
}
