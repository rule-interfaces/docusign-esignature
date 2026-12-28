public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                connectId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Connect.Users.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.IntegratedUserInfoList
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Users: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/connect/logs/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "connect"
        \.connectId
        "users"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Connect.Users.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Users {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Connect.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var emailSubstring: String?
        public var listIncludedUsers: String?
        public var startPosition: String?
        public var status: String?
        public var userNameSubstring: String?

        public init(count: String? = nil, emailSubstring: String? = nil, listIncludedUsers: String? = nil, startPosition: String? = nil, status: String? = nil, userNameSubstring: String? = nil) {
            self.count = count
            self.emailSubstring = emailSubstring
            self.listIncludedUsers = listIncludedUsers
            self.startPosition = startPosition
            self.status = status
            self.userNameSubstring = userNameSubstring
        }
    }
}
