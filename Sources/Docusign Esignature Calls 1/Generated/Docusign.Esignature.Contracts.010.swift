public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts.API.Diagnostics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequestLogs: RequestLogs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Request.ListQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ApiRequestLogsResult
            func delete() async throws(Docusign.Esignature.Failure)
            func get(requestLogId: String) async throws(Docusign.Esignature.Failure) -> String
        }
    }
}

extension DocusignEsignatureContracts.API.Diagnostics.RequestLogs: HTTP.Interface {}

extension DocusignEsignatureContracts.API.Diagnostics.RequestLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/diagnostics/request_logs"
        HTTP.Query.form(DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/diagnostics/request_logs"
    }
}

extension DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/diagnostics/request_logs"
        \.requestLogId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts.API.Diagnostics.RequestLogs {
    public enum Request {}
}

extension DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var encoding: String?

        public init(encoding: String? = nil) {
            self.encoding = encoding
        }
    }
}
