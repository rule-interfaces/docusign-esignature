import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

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
        itemType: String? = nil,
        preserveExistingSharedAccess: String? = nil,
        userIds: String? = nil,
        accountId: String? = nil,
        endPosition: String? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        nextUri: String? = nil,
        previousUri: String? = nil,
        resultSetSize: String? = nil,
        sharedAccess: [Docusign.Esignature.MemberSharedItems]? = nil,
        startPosition: String? = nil,
        totalSetSize: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSharedAccess {
        try await self.contract.accounts.sharedAccess.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.SharedAccess.Request.UpdateQuery(itemType: itemType, preserveExistingSharedAccess: preserveExistingSharedAccess, userIds: userIds),
            DocusignEsignatureContracts2.Accounts.SharedAccess.Request.Update(
                accountId: accountId,
                endPosition: endPosition,
                errorDetails: errorDetails,
                nextUri: nextUri,
                previousUri: previousUri,
                resultSetSize: resultSetSize,
                sharedAccess: sharedAccess,
                startPosition: startPosition,
                totalSetSize: totalSetSize
            )
        )
    }
}
