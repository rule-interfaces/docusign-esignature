public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Group {
    public struct Brands: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Docusign.Esignature.Path.Account.Group {
    public var brands: Docusign.Esignature.Path.Account.Group.Brands { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Docusign.Esignature.Path.Account.Group.Brands {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupBrands {
        try await self.contract.accounts.groups.brands.list(accountId: self.accountId, groupId: self.groupId)
    }

    public func update(brands: [Docusign.Esignature.BrandRequest]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupBrands {
        try await self.contract.accounts.groups.brands.update(accountId: self.accountId, groupId: self.groupId, DocusignEsignatureContracts2.Accounts.Groups.Brands.Request.Update(brands: brands))
    }

    public func delete(brands: [Docusign.Esignature.BrandRequest]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupBrands {
        try await self.contract.accounts.groups.brands.delete(accountId: self.accountId, groupId: self.groupId, DocusignEsignatureContracts2.Accounts.Groups.Brands.Request.Delete(brands: brands))
    }
}
