import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Brand {
    public struct File: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let brandId: String
    }
}

extension Docusign.Esignature.Path.Account.Brand {
    public var file: Docusign.Esignature.Path.Account.Brand.File { .init(contract: contract, accountId: accountId, brandId: brandId) }
}

extension Docusign.Esignature.Path.Account.Brand.File {
    public func get() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.brands.file.get(accountId: self.accountId, brandId: self.brandId) }
}
