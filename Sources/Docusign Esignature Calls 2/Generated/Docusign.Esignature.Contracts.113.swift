public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Workspace.Folder {
    public struct Files: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let workspaceId: String
        package let folderId: String
    }
}

extension Docusign.Esignature.Path.Account.Workspace.Folder {
    public var files: Docusign.Esignature.Path.Account.Workspace.Folder.Files { .init(contract: contract, accountId: accountId, workspaceId: workspaceId, folderId: folderId) }
}

extension Docusign.Esignature.Path.Account.Workspace.Folder.Files {
    public func create() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkspaceItem {
        try await self.contract.accounts.workspaces.folders.files.create(accountId: self.accountId, workspaceId: self.workspaceId, folderId: self.folderId)
    }
}
