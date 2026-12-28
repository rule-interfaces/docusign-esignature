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

extension DocusignEsignatureContracts3.Accounts.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorizations: Authorizations.Interface, Sendable {
        public protocol Interface {
            var agent: DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent { get }
            func list(
                accountId: String,
                userId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorizations
            func create(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorizationsResponse
            func delete(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorizationsDeleteResponse
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "authorizations"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "authorizations"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.Create.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "authorizations"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var activeOnly: String?
        public var count: String?
        public var emailSubstring: String?
        public var includeClosedUsers: String?
        public var permissions: String?
        public var startPosition: String?
        public var taskSource: String?
        public var taskType: String?
        public var userNameSubstring: String?

        public init(
            activeOnly: String? = nil,
            count: String? = nil,
            emailSubstring: String? = nil,
            includeClosedUsers: String? = nil,
            permissions: String? = nil,
            startPosition: String? = nil,
            taskSource: String? = nil,
            taskType: String? = nil,
            userNameSubstring: String? = nil
        ) {
            self.activeOnly = activeOnly
            self.count = count
            self.emailSubstring = emailSubstring
            self.includeClosedUsers = includeClosedUsers
            self.permissions = permissions
            self.startPosition = startPosition
            self.taskSource = taskSource
            self.taskType = taskType
            self.userNameSubstring = userNameSubstring
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var authorizations: [Docusign.Esignature.UserAuthorizationCreateRequestWithId]?

        public init(authorizations: [Docusign.Esignature.UserAuthorizationCreateRequestWithId]? = nil) {
            self.authorizations = authorizations
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var authorizations: [String]?

        public init(authorizations: [String]? = nil) {
            self.authorizations = authorizations
        }
    }
}
