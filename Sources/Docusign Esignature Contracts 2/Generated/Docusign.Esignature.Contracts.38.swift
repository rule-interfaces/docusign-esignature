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

extension DocusignEsignatureContracts2.Accounts.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notification: Notification.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, templateId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notification
            func update(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Notification.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notification
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Notification: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Notification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "notification"
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Notification.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "notification"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Notification.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Notification {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Notification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expirations: Docusign.Esignature.Expirations?
        public var password: String?
        public var reminders: Docusign.Esignature.Reminders?
        @Named("useAccountDefaults")
        public var useAccountDefaults: String?

        public init(expirations: Docusign.Esignature.Expirations? = nil, password: String? = nil, reminders: Docusign.Esignature.Reminders? = nil, useAccountDefaults: String? = nil) {
            self.expirations = expirations
            self.password = password
            self.reminders = reminders
            self.useAccountDefaults = useAccountDefaults
        }
    }
}
