import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Docusign.Esignature.Path.Account.Brand {
    public struct Resource: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let brandId: String
        package let resourceContentType: String
    }
}

extension Docusign.Esignature.Path.Account.Brand {
    public func resource(_ resourceContentType: String) -> Docusign.Esignature.Path.Account.Brand.Resource {
        .init(contract: contract, accountId: accountId, brandId: brandId, resourceContentType: resourceContentType)
    }
}

extension Docusign.Esignature.Path.Account.Brand.Resource {
    public func get(langcode: String? = nil, returnMaster: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.brands.resources.get(
            accountId: self.accountId,
            brandId: self.brandId,
            resourceContentType: self.resourceContentType,
            DocusignEsignatureContracts1.Accounts.Brands.Resources.Request.GetQuery(langcode: langcode, returnMaster: returnMaster)
        )
    }

    public func update(fileXml: HTTP.Body.Multipart.File) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BrandResources {
        try await self.contract.accounts.brands.resources.update(
            accountId: self.accountId,
            brandId: self.brandId,
            resourceContentType: self.resourceContentType,
            DocusignEsignatureContracts1.Accounts.Brands.Resources.Request.Update(fileXml: fileXml)
        )
    }
}
