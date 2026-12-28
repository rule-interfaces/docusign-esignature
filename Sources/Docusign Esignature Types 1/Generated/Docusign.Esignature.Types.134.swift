import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiagnosticsSettingsInformation: Hashable, Sendable, JSON.Coded {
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
