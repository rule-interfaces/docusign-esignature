import Docusign_Esignature_Contracts_1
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
        replaceBrand: String? = nil,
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
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Brand {
        try await self.contract.accounts.brands.update(
            accountId: self.accountId,
            brandId: self.brandId,
            DocusignEsignatureContracts1.Accounts.Brands.Request.UpdateQuery(replaceBrand: replaceBrand),
            DocusignEsignatureContracts1.Accounts.Brands.Request.Update(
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

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.brands.delete(accountId: self.accountId, brandId: self.brandId) }
}
