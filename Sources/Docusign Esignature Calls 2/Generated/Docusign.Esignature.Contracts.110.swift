public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct Workspace: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let workspaceId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func workspace(_ workspaceId: String) -> Docusign.Esignature.Path.Account.Workspace { .init(contract: contract, accountId: accountId, workspaceId: workspaceId) }
}

extension Docusign.Esignature.Path.Account.Workspace {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workspace {
        try await self.contract.accounts.workspaces.get(accountId: self.accountId, workspaceId: self.workspaceId)
    }

    public func update(
        billableAccountId: String? = nil,
        callerInformation: Docusign.Esignature.WorkspaceUser? = nil,
        created: String? = nil,
        createdByInformation: Docusign.Esignature.WorkspaceUser? = nil,
        lastModified: String? = nil,
        lastModifiedByInformation: Docusign.Esignature.WorkspaceUser? = nil,
        settings: Docusign.Esignature.WorkspaceSettings? = nil,
        status: String? = nil,
        workspaceBaseUrl: String? = nil,
        workspaceDescription: String? = nil,
        workspaceId: String? = nil,
        workspaceName: String? = nil,
        workspaceUri: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workspace {
        try await self.contract.accounts.workspaces.update(
            accountId: self.accountId,
            workspaceId: self.workspaceId,
            DocusignEsignatureContracts3.Accounts.Workspaces.Request.Update(
                billableAccountId: billableAccountId,
                callerInformation: callerInformation,
                created: created,
                createdByInformation: createdByInformation,
                lastModified: lastModified,
                lastModifiedByInformation: lastModifiedByInformation,
                settings: settings,
                status: status,
                workspaceBaseUrl: workspaceBaseUrl,
                workspaceDescription: workspaceDescription,
                workspaceId: workspaceId,
                workspaceName: workspaceName,
                workspaceUri: workspaceUri
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workspace {
        try await self.contract.accounts.workspaces.delete(accountId: self.accountId, workspaceId: self.workspaceId)
    }
}
