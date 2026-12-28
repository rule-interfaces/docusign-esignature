import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BulkSendList: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let bulkSendListId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func bulkSendList(_ bulkSendListId: String) -> Docusign.Esignature.Path.Account.BulkSendList { .init(contract: contract, accountId: accountId, bulkSendListId: bulkSendListId) }
}

extension Docusign.Esignature.Path.Account.BulkSendList {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingList {
        try await self.contract.accounts.bulkSendLists.get(accountId: self.accountId, bulkSendListId: self.bulkSendListId)
    }

    public func update(
        bulkCopies: [Docusign.Esignature.BulkSendingCopy]? = nil,
        listId: String? = nil,
        name: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingList {
        try await self.contract.accounts.bulkSendLists.update(
            accountId: self.accountId,
            bulkSendListId: self.bulkSendListId,
            DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Update(bulkCopies: bulkCopies, listId: listId, name: name)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingListSummaries {
        try await self.contract.accounts.bulkSendLists.delete(accountId: self.accountId, bulkSendListId: self.bulkSendListId)
    }

    public func send(batchName: String? = nil, envelopeOrTemplateId: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendResponse {
        try await self.contract.accounts.bulkSendLists.send(
            accountId: self.accountId,
            bulkSendListId: self.bulkSendListId,
            DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Send(batchName: batchName, envelopeOrTemplateId: envelopeOrTemplateId)
        )
    }

    public func test(batchName: String? = nil, envelopeOrTemplateId: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendTestResponse {
        try await self.contract.accounts.bulkSendLists.test(
            accountId: self.accountId,
            bulkSendListId: self.bulkSendListId,
            DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Test(batchName: batchName, envelopeOrTemplateId: envelopeOrTemplateId)
        )
    }
}
