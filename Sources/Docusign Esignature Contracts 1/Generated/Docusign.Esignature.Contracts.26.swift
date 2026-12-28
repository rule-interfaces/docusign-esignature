public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Connect.Logs.Request.GetAccountIdQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectLogs
            func delete(accountId: String) async throws(Docusign.Esignature.Failure)
            func get(
                accountId: String,
                logId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Connect.Logs.Request.GetAccountIdLogIdQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectLog
            func delete(accountId: String, logId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Logs: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.Logs.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "connect/logs"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Connect.Logs.Request.GetAccountIdQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Logs.DeleteAccountId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "connect/logs"
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Logs.GetAccountIdLogId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "connect/logs"
        \.logId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Connect.Logs.Request.GetAccountIdLogIdQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Logs.DeleteAccountIdLogId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "connect/logs"
        \.logId
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Logs {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Connect.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var fromDate: String?
        public var toDate: String?

        public init(fromDate: String? = nil, toDate: String? = nil) {
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdLogIdQuery: Hashable, Sendable, Form.Coded {
        public var additionalInfo: String?

        public init(additionalInfo: String? = nil) {
            self.additionalInfo = additionalInfo
        }
    }
}
