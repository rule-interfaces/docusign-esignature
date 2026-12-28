import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.BulkSendBatchStep {
    public struct Envelopes: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let bulkSendBatchId: String
    }
}

extension Docusign.Esignature.Path.Account.BulkSendBatchStep {
    public var envelopes: Docusign.Esignature.Path.Account.BulkSendBatchStep.Envelopes { .init(contract: contract, accountId: accountId, bulkSendBatchId: bulkSendBatchId) }
}

extension Docusign.Esignature.Path.Account.BulkSendBatchStep.Envelopes {
    public func list(
        count: String? = nil,
        include: String? = nil,
        order: String? = nil,
        orderBy: String? = nil,
        searchText: String? = nil,
        startPosition: String? = nil,
        status: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesInformation {
        try await self.contract.accounts.bulkSendBatch.envelopes.list(
            accountId: self.accountId,
            bulkSendBatchId: self.bulkSendBatchId,
            DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes.Request.ListQuery(
                count: count,
                include: include,
                order: order,
                orderBy: orderBy,
                searchText: searchText,
                startPosition: startPosition,
                status: status
            )
        )
    }
}
