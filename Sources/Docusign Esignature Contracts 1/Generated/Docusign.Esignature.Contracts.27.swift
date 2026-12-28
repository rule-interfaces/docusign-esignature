import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectOAuthConfig
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Connect.Oauth.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectOAuthConfig
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Connect.Oauth.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectOAuthConfig
            func delete(accountId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Oauth: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.Oauth.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "connect/oauth"
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Oauth.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "connect/oauth"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Connect.Oauth.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Oauth.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "connect/oauth"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Connect.Oauth.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Oauth.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "connect/oauth"
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Oauth {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Connect.Oauth.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authorizationServerUrl")
        public var authorizationServerUrl: String?
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: String?
        @Named("customParameters")
        public var customParameters: [String: String]?
        public var scope: String?

        public init(authorizationServerUrl: String? = nil, clientId: String? = nil, clientSecret: String? = nil, customParameters: [String: String]? = nil, scope: String? = nil) {
            self.authorizationServerUrl = authorizationServerUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.customParameters = customParameters
            self.scope = scope
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Oauth.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("authorizationServerUrl")
        public var authorizationServerUrl: String?
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: String?
        @Named("customParameters")
        public var customParameters: [String: String]?
        public var scope: String?

        public init(authorizationServerUrl: String? = nil, clientId: String? = nil, clientSecret: String? = nil, customParameters: [String: String]? = nil, scope: String? = nil) {
            self.authorizationServerUrl = authorizationServerUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.customParameters = customParameters
            self.scope = scope
        }
    }
}
