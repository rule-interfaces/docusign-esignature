public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct Brand: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let brandId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func brand(_ brandId: String) -> Docusign.Esignature.Path.Account.Brand { .init(contract: contract, accountId: accountId, brandId: brandId) }
}

extension Docusign.Esignature.Path.Account.Brand {
    public func get(includeExternalReferences: String? = nil, includeLogos: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Brand {
        try await self.contract.accounts.brands.get(
            accountId: self.accountId,
            brandId: self.brandId,
            DocusignEsignatureContracts1.Accounts.Brands.Request.GetQuery(includeExternalReferences: includeExternalReferences, includeLogos: includeLogos)
        )
    }

    public func update(
        _ query: DocusignEsignatureContracts1.Accounts.Brands.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.Brands.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Brand {
        try await self.contract.accounts.brands.update(accountId: self.accountId, brandId: self.brandId, query, request)
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.brands.delete(accountId: self.accountId, brandId: self.brandId) }
}
