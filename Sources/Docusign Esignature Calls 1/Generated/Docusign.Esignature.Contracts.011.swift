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

extension DocusignEsignatureContracts.API.Diagnostics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DiagnosticsSettingsInformation
            func update(_ request: DocusignEsignatureContracts.API.Diagnostics.Settings.Request.Update) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DiagnosticsSettingsInformation
        }
    }
}

extension DocusignEsignatureContracts.API.Diagnostics.Settings: HTTP.Interface {}

extension DocusignEsignatureContracts.API.Diagnostics.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/diagnostics/settings"
    }
}

extension DocusignEsignatureContracts.API.Diagnostics.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/diagnostics/settings"
        HTTP.Body.json(DocusignEsignatureContracts.API.Diagnostics.Settings.Request.Update.self)
    }
}

extension DocusignEsignatureContracts.API.Diagnostics.Settings {
    public enum Request {}
}

extension DocusignEsignatureContracts.API.Diagnostics.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("apiRequestLogging")
        public var apiRequestLogging: String?
        @Named("apiRequestLogMaxEntries")
        public var apiRequestLogMaxEntries: String?
        @Named("apiRequestLogRemainingEntries")
        public var apiRequestLogRemainingEntries: String?

        public init(apiRequestLogging: String? = nil, apiRequestLogMaxEntries: String? = nil, apiRequestLogRemainingEntries: String? = nil) {
            self.apiRequestLogging = apiRequestLogging
            self.apiRequestLogMaxEntries = apiRequestLogMaxEntries
            self.apiRequestLogRemainingEntries = apiRequestLogRemainingEntries
        }
    }
}
