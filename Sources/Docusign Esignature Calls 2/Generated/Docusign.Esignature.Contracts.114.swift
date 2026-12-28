public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Workspace.Folder {
    public struct File: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let workspaceId: String
        package let folderId: String
        package let fileId: String
    }
}

extension Docusign.Esignature.Path.Account.Workspace.Folder {
    public func file(_ fileId: String) -> Docusign.Esignature.Path.Account.Workspace.Folder.File {
        .init(contract: contract, accountId: accountId, workspaceId: workspaceId, folderId: folderId, fileId: fileId)
    }
}

extension Docusign.Esignature.Path.Account.Workspace.Folder.File {
    public func get(isDownload: String? = nil, pdfVersion: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.workspaces.folders.files.get(
            accountId: self.accountId,
            workspaceId: self.workspaceId,
            folderId: self.folderId,
            fileId: self.fileId,
            DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Request.GetQuery(isDownload: isDownload, pdfVersion: pdfVersion)
        )
    }

    public func update() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkspaceItem {
        try await self.contract.accounts.workspaces.folders.files.update(accountId: self.accountId, workspaceId: self.workspaceId, folderId: self.folderId, fileId: self.fileId)
    }
}
