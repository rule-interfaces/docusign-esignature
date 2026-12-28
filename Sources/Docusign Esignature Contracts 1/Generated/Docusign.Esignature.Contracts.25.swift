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

extension DocusignEsignatureContracts1.Accounts.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Failures: Failures.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: DocusignEsignatureContracts1.Accounts.Connect.Failures.Request.GetQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectLogs
            func delete(accountId: String, failureId: String) async throws(Docusign.Esignature.Failure) -> JSON
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Failures: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.Failures.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "connect/failures"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Connect.Failures.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Failures.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "connect/failures"
        \.failureId
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Failures {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Connect.Failures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fromDate: String?
        public var toDate: String?

        public init(fromDate: String? = nil, toDate: String? = nil) {
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}
