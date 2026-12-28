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

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetryQueue: RetryQueue.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectFailureResults
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.Request.UpdateAccountIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectFailureResults
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.UpdateAccountIdEnvelopeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "connect/envelopes"
        \.envelopeId
        "retry_queue"
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.UpdateAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "connect/envelopes/retry_queue"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.Request.UpdateAccountIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("envelopeIds")
        public var envelopeIds: [String]?
        public var synchronous: String?

        public init(envelopeIds: [String]? = nil, synchronous: String? = nil) {
            self.envelopeIds = envelopeIds
            self.synchronous = synchronous
        }
    }
}
