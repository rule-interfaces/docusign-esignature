import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct Folders: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var folders: Docusign.Esignature.Path.Account.Folders { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Folders {
    public func list(
        count: String? = nil,
        include: String? = nil,
        includeItems: String? = nil,
        startPosition: String? = nil,
        subFolderDepth: String? = nil,
        template: String? = nil,
        userFilter: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FoldersResponse {
        try await self.contract.accounts.folders.list(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Folders.Request.ListQuery(
                count: count,
                include: include,
                includeItems: includeItems,
                startPosition: startPosition,
                subFolderDepth: subFolderDepth,
                template: template,
                userFilter: userFilter
            )
        )
    }
}
