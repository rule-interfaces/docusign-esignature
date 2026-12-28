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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignatureImage: SignatureImage.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> [Byte]
            func update(accountId: String, envelopeId: String, recipientId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "signature_image"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/gif"))
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "gif"), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "signature_image"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeChrome: String?

        public init(includeChrome: String? = nil) {
            self.includeChrome = includeChrome
        }
    }
}
