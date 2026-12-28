import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BulkSendLists: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var bulkSendLists: Docusign.Esignature.Path.Account.BulkSendLists { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BulkSendLists {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingListSummaries { try await self.contract.accounts.bulkSendLists.list(accountId: self.accountId) }

    public func create(
        bulkCopies: [Docusign.Esignature.BulkSendingCopy]? = nil,
        listId: String? = nil,
        name: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingList {
        try await self.contract.accounts.bulkSendLists.create(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Create(bulkCopies: bulkCopies, listId: listId, name: name)
        )
    }
}
