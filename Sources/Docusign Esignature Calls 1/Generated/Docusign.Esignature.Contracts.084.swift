public import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct SharedAccess: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var sharedAccess: Docusign.Esignature.Path.Account.SharedAccess { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.SharedAccess {
    public func list(
        count: String? = nil,
        envelopesNotSharedUserStatus: String? = nil,
        folderIds: String? = nil,
        itemType: String? = nil,
        searchText: String? = nil,
        shared: String? = nil,
        startPosition: String? = nil,
        userIds: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSharedAccess {
        try await self.contract.accounts.sharedAccess.list(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.SharedAccess.Request.ListQuery(
                count: count,
                envelopesNotSharedUserStatus: envelopesNotSharedUserStatus,
                folderIds: folderIds,
                itemType: itemType,
                searchText: searchText,
                shared: shared,
                startPosition: startPosition,
                userIds: userIds
            )
        )
    }

    public func update(
        _ query: DocusignEsignatureContracts2.Accounts.SharedAccess.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts2.Accounts.SharedAccess.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSharedAccess {
        try await self.contract.accounts.sharedAccess.update(accountId: self.accountId, query, request)
    }
}
