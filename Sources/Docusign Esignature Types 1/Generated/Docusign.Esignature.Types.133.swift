import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiRequestLogsResult: Hashable, Sendable, JSON.Coded {
        @Named("apiRequestLogs")
        public var apiRequestLogs: [Docusign.Esignature.ApiRequestLog]?

        public init(apiRequestLogs: [Docusign.Esignature.ApiRequestLog]? = nil) {
            self.apiRequestLogs = apiRequestLogs
        }
    }
}
