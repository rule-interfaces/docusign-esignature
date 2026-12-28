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

extension DocusignEsignatureContracts3.Accounts.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomSettings: CustomSettings.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, userId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomSettingsInformation
            func update(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomSettingsInformation
            func delete(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomSettingsInformation
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CustomSettings: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.CustomSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "custom_settings"
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "custom_settings"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Request.Update.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "custom_settings"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CustomSettings {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("customSettings")
        public var customSettings: [Docusign.Esignature.NameValue]?

        public init(customSettings: [Docusign.Esignature.NameValue]? = nil) {
            self.customSettings = customSettings
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("customSettings")
        public var customSettings: [Docusign.Esignature.NameValue]?

        public init(customSettings: [Docusign.Esignature.NameValue]? = nil) {
            self.customSettings = customSettings
        }
    }
}
