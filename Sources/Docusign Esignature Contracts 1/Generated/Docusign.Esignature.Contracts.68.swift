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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sender: Sender.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeViews
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "views/sender"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("returnUrl")
        public var returnUrl: String?
        public var settings: Docusign.Esignature.EnvelopeViewSettings?
        @Named("viewAccess")
        public var viewAccess: String?

        public init(returnUrl: String? = nil, settings: Docusign.Esignature.EnvelopeViewSettings? = nil, viewAccess: String? = nil) {
            self.returnUrl = returnUrl
            self.settings = settings
            self.viewAccess = viewAccess
        }
    }
}
