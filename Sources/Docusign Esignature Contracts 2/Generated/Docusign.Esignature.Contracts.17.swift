import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationDefaults: NotificationDefaults.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotificationDefaults
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotificationDefaults
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "settings/notification_defaults"
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "settings/notification_defaults"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("apiEmailNotifications")
        public var apiEmailNotifications: Docusign.Esignature.NotificationDefaultSettings?
        @Named("emailNotifications")
        public var emailNotifications: Docusign.Esignature.NotificationDefaultSettings?

        @inline(never)
        public init(apiEmailNotifications: Docusign.Esignature.NotificationDefaultSettings? = nil, emailNotifications: Docusign.Esignature.NotificationDefaultSettings? = nil) {
            self.apiEmailNotifications = apiEmailNotifications
            self.emailNotifications = emailNotifications
        }
    }
}
