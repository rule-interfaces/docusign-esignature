public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agent: Agent.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                userId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorizations
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "authorizations/agent"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent.Request {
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
