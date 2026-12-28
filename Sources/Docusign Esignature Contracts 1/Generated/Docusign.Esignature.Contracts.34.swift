public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditEvents: AuditEvents.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                envelopeId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAuditEventResponse
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "audit_events"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}
