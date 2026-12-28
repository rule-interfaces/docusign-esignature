public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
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

extension DocusignEsignatureContracts2.Accounts.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                groupId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Groups.Users.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupUsersResponse
            func update(
                accountId: String,
                groupId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Groups.Users.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UsersResponse
            func delete(
                accountId: String,
                groupId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Groups.Users.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UsersResponse
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Users: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Groups.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        \.groupId
        "users"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Groups.Users.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        \.groupId
        "users"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Groups.Users.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        \.groupId
        "users"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Groups.Users.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Users {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Groups.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var startPosition: String?

        public init(count: String? = nil, startPosition: String? = nil) {
            self.count = count
            self.startPosition = startPosition
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var users: [Docusign.Esignature.UserInfo]?

        public init(users: [Docusign.Esignature.UserInfo]? = nil) {
            self.users = users
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var users: [Docusign.Esignature.UserInfo]?

        public init(users: [Docusign.Esignature.UserInfo]? = nil) {
            self.users = users
        }
    }
}
