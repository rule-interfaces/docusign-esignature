import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("brandCompany")
        public var brandCompany: String?
        @Named("brandId")
        public var brandId: String?
        @Named("brandLanguages")
        public var brandLanguages: [String]?
        @Named("brandName")
        public var brandName: String?
        public var colors: [Docusign.Esignature.NameValue]?
        @Named("defaultBrandLanguage")
        public var defaultBrandLanguage: String?
        @Named("emailContent")
        public var emailContent: [Docusign.Esignature.BrandEmailContent]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("isOrganizationBrand")
        public var isOrganizationBrand: String?
        @Named("isOverridingCompanyName")
        public var isOverridingCompanyName: Bool?
        @Named("isSendingDefault")
        public var isSendingDefault: Bool?
        @Named("isSigningDefault")
        public var isSigningDefault: Bool?
        @Named("landingPages")
        public var landingPages: [Docusign.Esignature.NameValue]?
        public var links: [Docusign.Esignature.BrandLink]?
        @Named("logoIds")
        public var logoIds: Docusign.Esignature.BrandLogoIds?
        public var logos: Docusign.Esignature.BrandLogos?
        @Named("organizationBrandLogo")
        public var organizationBrandLogo: String?
        public var resources: Docusign.Esignature.BrandResourceUrls?

        public init(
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
        ) {
            self.brandCompany = brandCompany
            self.brandId = brandId
            self.brandLanguages = brandLanguages
            self.brandName = brandName
            self.colors = colors
            self.defaultBrandLanguage = defaultBrandLanguage
            self.emailContent = emailContent
            self.errorDetails = errorDetails
            self.isOrganizationBrand = isOrganizationBrand
            self.isOverridingCompanyName = isOverridingCompanyName
            self.isSendingDefault = isSendingDefault
            self.isSigningDefault = isSigningDefault
            self.landingPages = landingPages
            self.links = links
            self.logoIds = logoIds
            self.logos = logos
            self.organizationBrandLogo = organizationBrandLogo
            self.resources = resources
        }
    }
}
