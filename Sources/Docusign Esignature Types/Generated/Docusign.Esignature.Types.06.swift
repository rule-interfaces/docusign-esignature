import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectLogs: Hashable, Sendable, JSON.Coded {
        public var failures: [Docusign.Esignature.ConnectLog]?
        public var logs: [Docusign.Esignature.ConnectLog]?
        @Named("totalRecords")
        public var totalRecords: String?
        public var type: String?

        public init(failures: [Docusign.Esignature.ConnectLog]? = nil, logs: [Docusign.Esignature.ConnectLog]? = nil, totalRecords: String? = nil, type: String? = nil) {
            self.failures = failures
            self.logs = logs
            self.totalRecords = totalRecords
            self.type = type
        }
    }
}
