import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BulkSendBatchStep: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let bulkSendBatchId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func bulkSendBatch(_ bulkSendBatchId: String) -> Docusign.Esignature.Path.Account.BulkSendBatchStep { .init(contract: contract, accountId: accountId, bulkSendBatchId: bulkSendBatchId) }
}

extension Docusign.Esignature.Path.Account.BulkSendBatchStep {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendBatchStatus {
        try await self.contract.accounts.bulkSendBatch.get(accountId: self.accountId, bulkSendBatchId: self.bulkSendBatchId)
    }

    public func update(batchName: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendBatchStatus {
        try await self.contract.accounts.bulkSendBatch.update(
            accountId: self.accountId,
            bulkSendBatchId: self.bulkSendBatchId,
            DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.UpdateAccountIdBulkSendBatchIdRequest(batchName: batchName)
        )
    }
}
