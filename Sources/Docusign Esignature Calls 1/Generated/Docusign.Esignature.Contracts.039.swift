import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct Brands: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var brands: Docusign.Esignature.Path.Account.Brands { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Brands {
    public func list(excludeDistributorBrand: String? = nil, includeLogos: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountBrands {
        try await self.contract.accounts.brands.list(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Brands.Request.ListQuery(excludeDistributorBrand: excludeDistributorBrand, includeLogos: includeLogos)
        )
    }

    public func create(
        brandCompany: String? = nil,
        brandId: String? = nil,
        brandLanguages: [String]? = nil,
        brandName: String? = nil,
        colors: [Docusign.Esignature.NameValue]? = nil,
        defaultBrandLanguage: String? = nil,
        emailContent: [Docusign.Esignature.BrandEmailContent]? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        isOrganizationBrand: String? = nil,
        isOverridingCompanyName: Bool? = nil,
        isSendingDefault: Bool? = nil,
        isSigningDefault: Bool? = nil,
        landingPages: [Docusign.Esignature.NameValue]? = nil,
        links: [Docusign.Esignature.BrandLink]? = nil,
        logoIds: Docusign.Esignature.BrandLogoIds? = nil,
        logos: Docusign.Esignature.BrandLogos? = nil,
        organizationBrandLogo: String? = nil,
        resources: Docusign.Esignature.BrandResourceUrls? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountBrands {
        try await self.contract.accounts.brands.create(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Brands.Request.Create(
                brandCompany: brandCompany,
                brandId: brandId,
                brandLanguages: brandLanguages,
                brandName: brandName,
                colors: colors,
                defaultBrandLanguage: defaultBrandLanguage,
                emailContent: emailContent,
                errorDetails: errorDetails,
                isOrganizationBrand: isOrganizationBrand,
                isOverridingCompanyName: isOverridingCompanyName,
                isSendingDefault: isSendingDefault,
                isSigningDefault: isSigningDefault,
                landingPages: landingPages,
                links: links,
                logoIds: logoIds,
                logos: logos,
                organizationBrandLogo: organizationBrandLogo,
                resources: resources
            )
        )
    }

    public func delete(brands: [Docusign.Esignature.BrandRequest]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountBrands {
        try await self.contract.accounts.brands.delete(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.Brands.Request.DeleteAccountIdRequest(brands: brands))
    }
}
