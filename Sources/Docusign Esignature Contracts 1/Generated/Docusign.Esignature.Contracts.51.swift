import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notification: Notification.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notification
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notification
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Notification: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "notification"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "notification"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Notification {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expirations: Docusign.Esignature.Expirations?
        public var reminders: Docusign.Esignature.Reminders?
        @Named("useAccountDefaults")
        public var useAccountDefaults: String?

        public init(expirations: Docusign.Esignature.Expirations? = nil, reminders: Docusign.Esignature.Reminders? = nil, useAccountDefaults: String? = nil) {
            self.expirations = expirations
            self.reminders = reminders
            self.useAccountDefaults = useAccountDefaults
        }
    }
}
