public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Workspace.Folder.File {
    public struct Pages: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let workspaceId: String
        package let folderId: String
        package let fileId: String
    }
}

extension Docusign.Esignature.Path.Account.Workspace.Folder.File {
    public var pages: Docusign.Esignature.Path.Account.Workspace.Folder.File.Pages { .init(contract: contract, accountId: accountId, workspaceId: workspaceId, folderId: folderId, fileId: fileId) }
}

extension Docusign.Esignature.Path.Account.Workspace.Folder.File.Pages {
    public func list(
        count: String? = nil,
        dpi: String? = nil,
        maxHeight: String? = nil,
        maxWidth: String? = nil,
        startPosition: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PageImages {
        try await self.contract.accounts.workspaces.folders.files.pages.list(
            accountId: self.accountId,
            workspaceId: self.workspaceId,
            folderId: self.folderId,
            fileId: self.fileId,
            DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages.Request.ListQuery(count: count, dpi: dpi, maxHeight: maxHeight, maxWidth: maxWidth, startPosition: startPosition)
        )
    }
}
