import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct ChunkedUpload: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let chunkedUploadId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func chunkedUpload(_ chunkedUploadId: String) -> Docusign.Esignature.Path.Account.ChunkedUpload { .init(contract: contract, accountId: accountId, chunkedUploadId: chunkedUploadId) }
}

extension Docusign.Esignature.Path.Account.ChunkedUpload {
    public func get(include: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse {
        try await self.contract.accounts.chunkedUploads.get(
            accountId: self.accountId,
            chunkedUploadId: self.chunkedUploadId,
            DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.GetQuery(include: include)
        )
    }

    public func update(action: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse {
        try await self.contract.accounts.chunkedUploads.update(
            accountId: self.accountId,
            chunkedUploadId: self.chunkedUploadId,
            DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.UpdateAccountIdChunkedUploadIdQuery(action: action)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse {
        try await self.contract.accounts.chunkedUploads.delete(accountId: self.accountId, chunkedUploadId: self.chunkedUploadId)
    }
}
