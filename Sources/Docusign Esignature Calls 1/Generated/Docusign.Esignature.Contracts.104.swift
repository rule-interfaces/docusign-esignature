import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Brand {
    public struct Resources: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let brandId: String
    }
}

extension Docusign.Esignature.Path.Account.Brand {
    public var resources: Docusign.Esignature.Path.Account.Brand.Resources { .init(contract: contract, accountId: accountId, brandId: brandId) }
}

extension Docusign.Esignature.Path.Account.Brand.Resources {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BrandResourcesList {
        try await self.contract.accounts.brands.resources.list(accountId: self.accountId, brandId: self.brandId)
    }
}
