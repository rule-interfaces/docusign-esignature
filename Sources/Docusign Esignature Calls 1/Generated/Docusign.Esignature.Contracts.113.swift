import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct ChunkedUploadPart: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let chunkedUploadId: String
        package let chunkedUploadPartSeq: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func chunkedUploadPart(_ chunkedUploadId: String, _ chunkedUploadPartSeq: String) -> Docusign.Esignature.Path.Account.ChunkedUploadPart {
        .init(contract: contract, accountId: accountId, chunkedUploadId: chunkedUploadId, chunkedUploadPartSeq: chunkedUploadPartSeq)
    }
}

extension Docusign.Esignature.Path.Account.ChunkedUploadPart {
    public func update(chunkedUploadId: String? = nil, data: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse {
        try await self.contract.accounts.chunkedUploads.update(
            accountId: self.accountId,
            chunkedUploadId: self.chunkedUploadId,
            chunkedUploadPartSeq: self.chunkedUploadPartSeq,
            DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.UpdateAccountIdChunkedUploadIdChunkedUploadPartSeq(chunkedUploadId: chunkedUploadId, data: data)
        )
    }
}
