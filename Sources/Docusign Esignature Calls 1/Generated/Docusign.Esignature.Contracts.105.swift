public import Byte
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Brand {
    public struct Logo: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let brandId: String
        package let logoType: String
    }
}

extension Docusign.Esignature.Path.Account.Brand {
    public func logo(_ logoType: String) -> Docusign.Esignature.Path.Account.Brand.Logo { .init(contract: contract, accountId: accountId, brandId: brandId, logoType: logoType) }
}

extension Docusign.Esignature.Path.Account.Brand.Logo {
    public func get() async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.brands.logos.get(accountId: self.accountId, brandId: self.brandId, logoType: self.logoType)
    }

    public func update(_ request: [Byte]) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.brands.logos.update(accountId: self.accountId, brandId: self.brandId, logoType: self.logoType, request)
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.brands.logos.delete(accountId: self.accountId, brandId: self.brandId, logoType: self.logoType) }
}
