import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Brands: Brands.Interface, Sendable {
        public protocol Interface {
            var file: DocusignEsignatureContracts1.Accounts.Brands.File { get }
            var logos: DocusignEsignatureContracts1.Accounts.Brands.Logos { get }
            var resources: DocusignEsignatureContracts1.Accounts.Brands.Resources { get }
            func list(accountId: String, _ query: DocusignEsignatureContracts1.Accounts.Brands.Request.ListQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountBrands
            func create(accountId: String, _ request: DocusignEsignatureContracts1.Accounts.Brands.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountBrands
            func delete(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Brands.Request.DeleteAccountIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountBrands
            func get(accountId: String, brandId: String, _ query: DocusignEsignatureContracts1.Accounts.Brands.Request.GetQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Brand
            func update(
                accountId: String,
                brandId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Brands.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.Brands.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Brand
            func delete(accountId: String, brandId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Brands.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Brands.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Brands.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.DeleteAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Brands.Request.DeleteAccountIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Brands.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Brands.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Brands.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.DeleteAccountIdBrandId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Brands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var excludeDistributorBrand: String?
        public var includeLogos: String?

        public init(excludeDistributorBrand: String? = nil, includeLogos: String? = nil) {
            self.excludeDistributorBrand = excludeDistributorBrand
            self.includeLogos = includeLogos
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension DocusignEsignatureContracts1.Accounts.Brands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var brands: [Docusign.Esignature.BrandRequest]?

        public init(brands: [Docusign.Esignature.BrandRequest]? = nil) {
            self.brands = brands
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeExternalReferences: String?
        public var includeLogos: String?

        public init(includeExternalReferences: String? = nil, includeLogos: String? = nil) {
            self.includeExternalReferences = includeExternalReferences
            self.includeLogos = includeLogos
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var replaceBrand: String?

        public init(replaceBrand: String? = nil) {
            self.replaceBrand = replaceBrand
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
