import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectDebugLog: Hashable, Sendable, JSON.Coded {
        @Named("connectConfig")
        public var connectConfig: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("eventDateTime")
        public var eventDateTime: String?
        @Named("eventDescription")
        public var eventDescription: String?
        public var payload: String?

        public init(connectConfig: String? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil, eventDateTime: String? = nil, eventDescription: String? = nil, payload: String? = nil) {
            self.connectConfig = connectConfig
            self.errorDetails = errorDetails
            self.eventDateTime = eventDateTime
            self.eventDescription = eventDescription
            self.payload = payload
        }
    }
}
