import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct Workspaces: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var workspaces: Docusign.Esignature.Path.Account.Workspaces { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Workspaces {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkspaceList { try await self.contract.accounts.workspaces.list(accountId: self.accountId) }

    public func create(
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
        try await self.contract.accounts.workspaces.create(
            accountId: self.accountId,
            DocusignEsignatureContracts3.Accounts.Workspaces.Request.Create(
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
}
