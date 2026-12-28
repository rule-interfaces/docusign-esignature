import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiRequestLog: Hashable, Sendable, JSON.Coded {
        @Named("createdDateTime")
        public var createdDateTime: String?
        public var description: String?
        @Named("requestLogId")
        public var requestLogId: String?
        public var status: String?

        public init(createdDateTime: String? = nil, description: String? = nil, requestLogId: String? = nil, status: String? = nil) {
            self.createdDateTime = createdDateTime
            self.description = description
            self.requestLogId = requestLogId
            self.status = status
        }
    }
}
