public import Byte
public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DocusignEsignatureContracts1.Accounts.Envelopes.Comments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcript: Transcript.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                envelopeId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> [Byte]
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "comments/transcript"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/pdf"))
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "pdf"), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var encoding: String?

        public init(encoding: String? = nil) {
            self.encoding = encoding
        }
    }
}
