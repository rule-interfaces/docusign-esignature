public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Brands: Brands.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, groupId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupBrands
            func update(
                accountId: String,
                groupId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Groups.Brands.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupBrands
            func delete(
                accountId: String,
                groupId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Groups.Brands.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupBrands
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Brands: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Groups.Brands.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        \.groupId
        "brands"
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Brands.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        \.groupId
        "brands"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Groups.Brands.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Brands.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        \.groupId
        "brands"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Groups.Brands.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Brands {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Groups.Brands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var brands: [Docusign.Esignature.BrandRequest]?

        public init(brands: [Docusign.Esignature.BrandRequest]? = nil) {
            self.brands = brands
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Brands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var brands: [Docusign.Esignature.BrandRequest]?

        public init(brands: [Docusign.Esignature.BrandRequest]? = nil) {
            self.brands = brands
        }
    }
}
