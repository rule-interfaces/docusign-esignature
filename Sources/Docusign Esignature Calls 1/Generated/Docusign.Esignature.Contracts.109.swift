import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BulkSendBatchAction: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let bulkSendBatchId: String
        package let bulkAction: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func bulkSendBatchAction(_ bulkSendBatchId: String, _ bulkAction: String) -> Docusign.Esignature.Path.Account.BulkSendBatchAction {
        .init(contract: contract, accountId: accountId, bulkSendBatchId: bulkSendBatchId, bulkAction: bulkAction)
    }
}

extension Docusign.Esignature.Path.Account.BulkSendBatchAction {
    public func update(
        action: String? = nil,
        notification: Docusign.Esignature.Notification? = nil,
        voidReason: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendBatchStatus {
        try await self.contract.accounts.bulkSendBatch.update(
            accountId: self.accountId,
            bulkSendBatchId: self.bulkSendBatchId,
            bulkAction: self.bulkAction,
            DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.UpdateAccountIdBulkSendBatchIdBulkAction(action: action, notification: notification, voidReason: voidReason)
        )
    }
}
