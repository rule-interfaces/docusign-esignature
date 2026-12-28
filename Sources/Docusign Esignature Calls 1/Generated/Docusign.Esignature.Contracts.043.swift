import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct ChunkedUploads: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var chunkedUploads: Docusign.Esignature.Path.Account.ChunkedUploads { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.ChunkedUploads {
    public func create(chunkedUploadId: String? = nil, data: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse {
        try await self.contract.accounts.chunkedUploads.create(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.Create(chunkedUploadId: chunkedUploadId, data: data)
        )
    }
}
