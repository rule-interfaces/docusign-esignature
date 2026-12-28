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

extension DocusignEsignatureContracts2.Accounts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnoteConfiguration: EnoteConfiguration.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ENoteConfiguration
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ENoteConfiguration
            func delete(accountId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "settings/enote_configuration"
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "settings/enote_configuration"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "settings/enote_configuration"
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String?
        @Named("connectConfigured")
        public var connectConfigured: String?
        @Named("eNoteConfigured")
        public var eNoteConfigured: String?
        public var organization: String?
        public var password: String?
        @Named("userName")
        public var userName: String?

        public init(apiKey: String? = nil, connectConfigured: String? = nil, eNoteConfigured: String? = nil, organization: String? = nil, password: String? = nil, userName: String? = nil) {
            self.apiKey = apiKey
            self.connectConfigured = connectConfigured
            self.eNoteConfigured = eNoteConfigured
            self.organization = organization
            self.password = password
            self.userName = userName
        }
    }
}
