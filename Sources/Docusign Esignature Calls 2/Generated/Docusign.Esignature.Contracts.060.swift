public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct SearchFolder: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let searchFolderId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func searchFolder(_ searchFolderId: String) -> Docusign.Esignature.Path.Account.SearchFolder { .init(contract: contract, accountId: accountId, searchFolderId: searchFolderId) }
}

extension Docusign.Esignature.Path.Account.SearchFolder {
    public func get(
        all: String? = nil,
        count: String? = nil,
        fromDate: String? = nil,
        includeRecipients: String? = nil,
        order: String? = nil,
        orderBy: String? = nil,
        startPosition: String? = nil,
        toDate: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FolderItemResponse {
        try await self.contract.accounts.searchFolders.get(
            accountId: self.accountId,
            searchFolderId: self.searchFolderId,
            DocusignEsignatureContracts2.Accounts.SearchFolders.Request.GetQuery(
                all: all,
                count: count,
                fromDate: fromDate,
                includeRecipients: includeRecipients,
                order: order,
                orderBy: orderBy,
                startPosition: startPosition,
                toDate: toDate
            )
        )
    }
}
