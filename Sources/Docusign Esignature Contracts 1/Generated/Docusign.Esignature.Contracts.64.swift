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
    public struct Correct: Correct.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeViews
            func delete(accountId: String, envelopeId: String, _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Request.Delete) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "views/correct"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "views/correct"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Request {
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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("beginOnTagger")
        public var beginOnTagger: String?
        @Named("returnUrl")
        public var returnUrl: String?
        @Named("suppressNavigation")
        public var suppressNavigation: String?
        @Named("viewUrl")
        public var viewUrl: String?

        public init(beginOnTagger: String? = nil, returnUrl: String? = nil, suppressNavigation: String? = nil, viewUrl: String? = nil) {
            self.beginOnTagger = beginOnTagger
            self.returnUrl = returnUrl
            self.suppressNavigation = suppressNavigation
            self.viewUrl = viewUrl
        }
    }
}
