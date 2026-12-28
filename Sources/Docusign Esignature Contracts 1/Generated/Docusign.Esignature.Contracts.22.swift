public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Historical: Historical.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopePublishTransaction
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "connect/envelopes/publish/historical"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: Docusign.Esignature.ConnectCustomConfiguration?
        public var envelopes: [String]?

        @inline(never)
        public init(config: Docusign.Esignature.ConnectCustomConfiguration? = nil, envelopes: [String]? = nil) {
            self.config = config
            self.envelopes = envelopes
        }
    }
}
