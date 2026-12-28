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

extension DocusignEsignatureContracts3.Accounts.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Console: Console.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: DocusignEsignatureContracts3.Accounts.Views.Console.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeViews
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Views.Console: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Views.Console.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "views/console"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Views.Console.Request.Create.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Views.Console {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Views.Console.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("returnUrl")
        public var returnUrl: String?

        public init(envelopeId: String? = nil, returnUrl: String? = nil) {
            self.envelopeId = envelopeId
            self.returnUrl = returnUrl
        }
    }
}
