public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.Brands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, brandId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BrandResourcesList
            func get(
                accountId: String,
                brandId: String,
                resourceContentType: String,
                _ query: DocusignEsignatureContracts1.Accounts.Brands.Resources.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure)
            func update(
                accountId: String,
                brandId: String,
                resourceContentType: String,
                _ request: DocusignEsignatureContracts1.Accounts.Brands.Resources.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BrandResources
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
        "resources"
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
        "resources"
        \.resourceContentType
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Brands.Resources.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
        "resources"
        \.resourceContentType
        HTTP.Body.multipart(DocusignEsignatureContracts1.Accounts.Brands.Resources.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var langcode: String?
        public var returnMaster: String?

        public init(langcode: String? = nil, returnMaster: String? = nil) {
            self.langcode = langcode
            self.returnMaster = returnMaster
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var fileXml: HTTP.Body.Multipart.File

        public init(fileXml: HTTP.Body.Multipart.File) {
            self.fileXml = fileXml
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources.Request.Update {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let fileXml = files["file.xml"]?.first else { return nil }
        self.init(fileXml: fileXml)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file.xml"] = [fileXml]
        return parts
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Resources.Request.Update {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
