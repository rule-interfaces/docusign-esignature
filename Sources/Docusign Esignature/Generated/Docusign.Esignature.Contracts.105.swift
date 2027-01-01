public import Docusign_Esignature_Calls_1

extension Docusign.Esignature.Path.Account.Workspace {
    public struct Folders: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let workspaceId: String
    }
}

extension Docusign.Esignature.Path.Account.Workspace {
    public var folders: Docusign.Esignature.Path.Account.Workspace.Folders { .init(contract: contract, accountId: accountId, workspaceId: workspaceId) }
}
