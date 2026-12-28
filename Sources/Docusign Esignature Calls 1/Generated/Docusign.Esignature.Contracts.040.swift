import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BulkSendBatch: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var bulkSendBatch: Docusign.Esignature.Path.Account.BulkSendBatch { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BulkSendBatch {
    public func list(
        batchIds: String? = nil,
        count: String? = nil,
        fromDate: String? = nil,
        searchText: String? = nil,
        startPosition: String? = nil,
        status: String? = nil,
        toDate: String? = nil,
        userId: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendBatchSummaries {
        try await self.contract.accounts.bulkSendBatch.list(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.ListQuery(
                batchIds: batchIds,
                count: count,
                fromDate: fromDate,
                searchText: searchText,
                startPosition: startPosition,
                status: status,
                toDate: toDate,
                userId: userId
            )
        )
    }
}
