public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.Connect.All {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                connectId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Connect.All.Users.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.IntegratedConnectUserInfoList
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.All.Users: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.All.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "connect"
        \.connectId
        "all/users"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Connect.All.Users.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.All.Users {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Connect.All.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var domainUsersOnly: String?
        public var emailSubstring: String?
        public var startPosition: String?
        public var status: String?
        public var userNameSubstring: String?

        public init(count: String? = nil, domainUsersOnly: String? = nil, emailSubstring: String? = nil, startPosition: String? = nil, status: String? = nil, userNameSubstring: String? = nil) {
            self.count = count
            self.domainUsersOnly = domainUsersOnly
            self.emailSubstring = emailSubstring
            self.startPosition = startPosition
            self.status = status
            self.userNameSubstring = userNameSubstring
        }
    }
}
