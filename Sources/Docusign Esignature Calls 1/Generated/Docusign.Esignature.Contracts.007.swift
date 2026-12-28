import Coder_Macros
public import Docusign_Esignature_Types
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

extension DocusignEsignatureContracts.API.CurrentUser {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notary: Notary.Interface, Sendable {
        public protocol Interface {
            var journals: DocusignEsignatureContracts.API.CurrentUser.Notary.Journals { get }
            var jurisdictions: DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions { get }
            func get(_ query: DocusignEsignatureContracts.API.CurrentUser.Notary.Request.GetQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryResult
            func create(_ request: DocusignEsignatureContracts.API.CurrentUser.Notary.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notary
            func update(_ request: DocusignEsignatureContracts.API.CurrentUser.Notary.Request.Update) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notary
        }
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary: HTTP.Interface {}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/current_user/notary"
        HTTP.Query.form(DocusignEsignatureContracts.API.CurrentUser.Notary.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/current_user/notary"
        HTTP.Body.json(DocusignEsignatureContracts.API.CurrentUser.Notary.Request.Create.self)
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/current_user/notary"
        HTTP.Body.json(DocusignEsignatureContracts.API.CurrentUser.Notary.Request.Update.self)
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary {
    public enum Request {}
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeJurisdictions: String?

        public init(includeJurisdictions: String? = nil) {
            self.includeJurisdictions = includeJurisdictions
        }
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdDate")
        public var createdDate: String?
        public var enabled: String?
        public var searchable: String?
        @Named("userInfo")
        public var userInfo: Docusign.Esignature.UserInformation?

        @inline(never)
        public init(createdDate: String? = nil, enabled: String? = nil, searchable: String? = nil, userInfo: Docusign.Esignature.UserInformation? = nil) {
            self.createdDate = createdDate
            self.enabled = enabled
            self.searchable = searchable
            self.userInfo = userInfo
        }
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createdDate")
        public var createdDate: String?
        public var enabled: String?
        public var searchable: String?
        @Named("userInfo")
        public var userInfo: Docusign.Esignature.UserInformation?

        @inline(never)
        public init(createdDate: String? = nil, enabled: String? = nil, searchable: String? = nil, userInfo: Docusign.Esignature.UserInformation? = nil) {
            self.createdDate = createdDate
            self.enabled = enabled
            self.searchable = searchable
            self.userInfo = userInfo
        }
    }
}
