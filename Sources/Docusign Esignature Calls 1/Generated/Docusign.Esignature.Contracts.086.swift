public import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct Signatures: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var signatures: Docusign.Esignature.Path.Account.Signatures { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Signatures {
    public func list(stampFormat: String? = nil, stampName: String? = nil, stampType: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignaturesInformation {
        try await self.contract.accounts.signatures.list(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Signatures.Request.ListQuery(stampFormat: stampFormat, stampName: stampName, stampType: stampType)
        )
    }

    public func create(
        _ query: DocusignEsignatureContracts2.Accounts.Signatures.Request.CreateQuery,
        _ request: DocusignEsignatureContracts2.Accounts.Signatures.Request.Create
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignaturesInformation {
        try await self.contract.accounts.signatures.create(accountId: self.accountId, query, request)
    }

    public func update(accountSignatures: [Docusign.Esignature.AccountSignature]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignaturesInformation {
        try await self.contract.accounts.signatures.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdRequest(accountSignatures: accountSignatures)
        )
    }
}
