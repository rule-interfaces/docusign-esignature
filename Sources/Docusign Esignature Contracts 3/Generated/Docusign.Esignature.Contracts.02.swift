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

extension DocusignEsignatureContracts3.Accounts.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorization: Authorization.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Authorization.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorization
            func get(accountId: String, userId: String, authorizationId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorization
            func update(
                accountId: String,
                userId: String,
                authorizationId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Authorization.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorization
            func delete(accountId: String, userId: String, authorizationId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorization: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.Authorization.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "authorization"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Authorization.Request.Create.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "authorization"
        \.authorizationId
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorization.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "authorization"
        \.authorizationId
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Authorization.Request.Update.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorization.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "authorization"
        \.authorizationId
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorization {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("agentUser")
        public var agentUser: Docusign.Esignature.AuthorizationUser?
        @Named("endDate")
        public var endDate: String?
        public var permission: String?
        @Named("startDate")
        public var startDate: String?
        @Named("taskSource")
        public var taskSource: String?
        @Named("taskType")
        public var taskType: String?

        public init(
            agentUser: Docusign.Esignature.AuthorizationUser? = nil,
            endDate: String? = nil,
            permission: String? = nil,
            startDate: String? = nil,
            taskSource: String? = nil,
            taskType: String? = nil
        ) {
            self.agentUser = agentUser
            self.endDate = endDate
            self.permission = permission
            self.startDate = startDate
            self.taskSource = taskSource
            self.taskType = taskType
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("endDate")
        public var endDate: String?
        @Named("startDate")
        public var startDate: String?

        public init(endDate: String? = nil, startDate: String? = nil) {
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}
